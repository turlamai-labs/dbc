2429
((3) 0 () 5 ((q lib "dbc/main.rkt") (q 469 . 33) (q 118 . 4) (q 214 . 8) (q 2687 . 4)) () (h ! (equal) ((c def c (c (? . 0) q signal-mux)) c (? . 1)) ((c def c (c (? . 0) q token?)) c (? . 4)) ((c def c (c (? . 0) q dbc-version)) c (? . 2)) ((c def c (c (? . 0) q signal-float-kind)) c (? . 1)) ((c def c (c (? . 0) q signal)) c (? . 1)) ((c def c (c (? . 0) q message-dlc)) c (? . 3)) ((c def c (c (? . 0) q message-encode)) q (1812 . 9)) ((c def c (c (? . 0) q signal-receivers)) c (? . 1)) ((c def c (c (? . 0) q signal-mux-ranges)) c (? . 1)) ((c def c (c (? . 0) q dbc)) c (? . 2)) ((c def c (c (? . 0) q message-signals)) c (? . 3)) ((c def c (c (? . 0) q signal?)) c (? . 1)) ((c def c (c (? . 0) q struct:token)) c (? . 4)) ((c def c (c (? . 0) q signal-name)) c (? . 1)) ((c def c (c (? . 0) q struct:dbc)) c (? . 2)) ((c def c (c (? . 0) q signal-choices)) c (? . 1)) ((c def c (c (? . 0) q signal-minimum)) c (? . 1)) ((c def c (c (? . 0) q dbc?)) c (? . 2)) ((c def c (c (? . 0) q message-extended?)) c (? . 3)) ((c def c (c (? . 0) q message-id)) c (? . 3)) ((c def c (c (? . 0) q message-name)) c (? . 3)) ((c def c (c (? . 0) q signal-start-bit)) c (? . 1)) ((c def c (c (? . 0) q message-transmitter)) c (? . 3)) ((c def c (c (? . 0) q dbc-entries)) c (? . 2)) ((c def c (c (? . 0) q serialize-dbc)) q (59 . 3)) ((c def c (c (? . 0) q tokenize)) q (2617 . 3)) ((c def c (c (? . 0) q signal-encode)) q (2274 . 5)) ((c def c (c (? . 0) q signal-comment)) c (? . 1)) ((c def c (c (? . 0) q signal-unit)) c (? . 1)) ((c def c (c (? . 0) q message?)) c (? . 3)) ((c def c (c (? . 0) q parse-dbc)) q (0 . 3)) ((c def c (c (? . 0) q signal-little-endian?)) c (? . 1)) ((c def c (c (? . 0) q signal-scale)) c (? . 1)) ((c def c (c (? . 0) q signal-active?)) q (2501 . 4)) ((c def c (c (? . 0) q signal-offset)) c (? . 1)) ((c def c (c (? . 0) q token-text)) c (? . 4)) ((c def c (c (? . 0) q message-decode)) q (1472 . 8)) ((c def c (c (? . 0) q token-kind)) c (? . 4)) ((c def c (c (? . 0) q token)) c (? . 4)) ((c def c (c (? . 0) q signal-maximum)) c (? . 1)) ((c def c (c (? . 0) q struct:signal)) c (? . 1)) ((c def c (c (? . 0) q message)) c (? . 3)) ((c def c (c (? . 0) q struct:message)) c (? . 3)) ((c def c (c (? . 0) q signal-bit-count)) c (? . 1)) ((c def c (c (? . 0) q signal-decode)) q (2144 . 5)) ((c def c (c (? . 0) q message-signal)) q (2396 . 4)) ((c def c (c (? . 0) q signal-signed?)) c (? . 1))))
procedure
(parse-dbc text) -> dbc?
  text : string?
procedure
(serialize-dbc db) -> string?
  db : dbc?
struct
(struct dbc (version entries))
  version : (or/c string? #f)
  entries : list?
struct
(struct message (id extended? name dlc transmitter signals))
  id : exact-integer?
  extended? : boolean?
  name : symbol?
  dlc : exact-nonnegative-integer?
  transmitter : (or/c symbol? #f)
  signals : (listof signal?)
struct
(struct signal (name
                mux
                mux-ranges
                start-bit
                bit-count
                little-endian?
                signed?
                scale
                offset
                minimum
                maximum
                unit
                receivers
                float-kind
                choices
                comment))
  name : symbol?
  mux : (or/c #f (integer-in 0 65535) 'multiplexor)
  mux-ranges : list?
  start-bit : (integer-in 0 511)
  bit-count : (integer-in 1 64)
  little-endian? : boolean?
  signed? : boolean?
  scale : rational?
  offset : rational?
  minimum : (or/c rational? #f)
  maximum : (or/c rational? #f)
  unit : (or/c string? #f)
  receivers : (listof symbol?)
  float-kind : (or/c #f 'ieee)
  choices : (or/c hash? #f)
  comment : (or/c string? #f)
procedure
(message-decode  msg                                 
                 payload                             
                [#:decode-choices? decode-choices?]) 
 -> (hash/c symbol? (or/c exact-integer? rational? real? string?))
  msg : message?
  payload : bytes?
  decode-choices? : boolean? = #f
procedure
(message-encode  msg             
                 values          
                [#:base base     
                 #:dlc dlc]) -> bytes?
  msg : message?
  values : (hash/c symbol? real?)
  base : (or/c bytes? #f) = #f
  dlc : (or/c #f exact-nonnegative-integer?) = #f
procedure
(signal-decode sig payload)
 -> (or/c exact-integer? rational? real?)
  sig : signal?
  payload : bytes?
procedure
(signal-encode sig payload value) -> bytes?
  sig : signal?
  payload : bytes?
  value : real?
procedure
(message-signal msg name) -> (or/c signal? #f)
  msg : message?
  name : symbol?
procedure
(signal-active? sig switch) -> boolean?
  sig : signal?
  switch : (or/c exact-integer? #f)
procedure
(tokenize text) -> (listof token?)
  text : string?
struct
(struct token (kind text))
  kind : (or/c 'word 'string 'punct)
  text : string?
