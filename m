From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Fri, 24 Feb 2017 02:46:42 +0000
Message-ID: <23122.c282188727@nixpkgs.nixlore.dev>
In-Reply-To: <23122@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#issuecomment-282188727
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get one test failure on Darwin, but otherwise this looks good:

```
##### Testing packages.
ok  	archive/tar	0.043s
ok  	archive/zip	2.061s
ok  	bufio	0.108s
ok  	bytes	0.294s
ok  	compress/bzip2	0.058s
ok  	compress/flate	0.812s
ok  	compress/gzip	0.027s
ok  	compress/lzw	0.014s
ok  	compress/zlib	0.026s
ok  	container/heap	0.013s
ok  	container/list	0.012s
ok  	container/ring	0.026s
ok  	context	1.030s
ok  	crypto/aes	0.045s
ok  	crypto/cipher	0.035s
ok  	crypto/des	0.026s
ok  	crypto/dsa	0.016s
ok  	crypto/ecdsa	0.095s
ok  	crypto/elliptic	0.053s
ok  	crypto/hmac	0.037s
ok  	crypto/md5	0.013s
ok  	crypto/rand	0.032s
ok  	crypto/rc4	0.130s
ok  	crypto/rsa	0.121s
ok  	crypto/sha1	0.039s
ok  	crypto/sha256	0.014s
ok  	crypto/sha512	0.016s
ok  	crypto/subtle	0.016s
ok  	crypto/tls	0.525s
ok  	crypto/x509	1.210s
ok  	database/sql	0.454s
ok  	database/sql/driver	0.012s
ok  	debug/dwarf	0.027s
ok  	debug/elf	0.037s
ok  	debug/gosym	0.552s
ok  	debug/macho	0.015s
ok  	debug/pe	0.021s
ok  	debug/plan9obj	0.013s
ok  	encoding/ascii85	0.013s
ok  	encoding/asn1	0.014s
ok  	encoding/base32	0.014s
ok  	encoding/base64	0.015s
ok  	encoding/binary	0.015s
ok  	encoding/csv	0.010s
ok  	encoding/gob	0.055s
ok  	encoding/hex	0.011s
ok  	encoding/json	0.495s
ok  	encoding/pem	0.031s
ok  	encoding/xml	0.021s
ok  	errors	0.012s
ok  	expvar	0.023s
ok  	flag	0.014s
ok  	fmt	0.128s
ok  	go/ast	0.017s
ok  	go/build	0.289s
ok  	go/constant	0.014s
ok  	go/doc	0.065s
ok  	go/format	0.018s
ok  	go/internal/gccgoimporter	0.019s
ok  	go/internal/gcimporter	1.291s
ok  	go/parser	0.037s
ok  	go/printer	0.434s
ok  	go/scanner	0.016s
ok  	go/token	0.031s
ok  	go/types	0.605s
ok  	hash/adler32	0.018s
ok  	hash/crc32	0.017s
ok  	hash/crc64	0.014s
ok  	hash/fnv	0.013s
ok  	html	0.015s
ok  	html/template	0.057s
ok  	image	0.131s
ok  	image/color	0.081s
ok  	image/draw	0.080s
ok  	image/gif	0.102s
ok  	image/jpeg	0.180s
ok  	image/png	0.048s
ok  	index/suffixarray	0.019s
ok  	internal/pprof/profile	0.013s
ok  	internal/singleflight	0.023s
ok  	internal/trace	0.454s
ok  	io	0.030s
ok  	io/ioutil	0.019s
ok  	log	0.012s
ok  	log/syslog	1.262s
ok  	math	0.015s
ok  	math/big	1.921s
ok  	math/cmplx	0.010s
ok  	math/rand	0.074s
ok  	mime	0.017s
ok  	mime/multipart	0.270s
ok  	mime/quotedprintable	0.126s
ok  	net	4.260s
ok  	net/http	3.391s
ok  	net/http/cgi	0.692s
ok  	net/http/cookiejar	0.027s
ok  	net/http/fcgi	0.025s
ok  	net/http/httptest	0.027s
ok  	net/http/httptrace	0.024s
ok  	net/http/httputil	0.053s
ok  	net/http/internal	0.016s
ok  	net/internal/socktest	0.016s
ok  	net/mail	0.024s
ok  	net/rpc	0.036s
ok  	net/rpc/jsonrpc	0.026s
ok  	net/smtp	0.029s
ok  	net/textproto	0.018s
ok  	net/url	0.023s
ok  	os	0.457s
ok  	os/exec	0.630s
ok  	os/signal	1.637s
ok  	os/user	0.018s
ok  	path	0.015s
ok  	path/filepath	0.044s
ok  	reflect	0.116s
ok  	regexp	0.150s
ok  	regexp/syntax	0.846s
ok  	runtime	22.355s
ok  	runtime/debug	0.020s
ok  	runtime/internal/atomic	0.140s
ok  	runtime/internal/sys	0.012s
ok  	runtime/pprof	1.876s
ok  	runtime/pprof/internal/protopprof	0.015s
ok  	runtime/trace	2.241s
ok  	sort	0.077s
ok  	strconv	0.796s
ok  	strings	0.116s
ok  	sync	0.247s
ok  	sync/atomic	0.039s
ok  	syscall	0.126s
ok  	testing	2.267s
ok  	testing/quick	0.064s
ok  	text/scanner	0.013s
ok  	text/tabwriter	0.013s
ok  	text/template	0.513s
ok  	text/template/parse	0.019s
--- FAIL: TestParseInLocation (0.00s)
	format_test.go:264: ParseInLocation(Feb 01 2013 AST, Baghdad) = 2013-02-01 00:00:00 +0000 AST, want 2013-02-01 00:00:00 +0300 +03
FAIL
FAIL	time	2.395s
ok  	unicode	0.014s
ok  	unicode/utf16	0.013s
ok  	unicode/utf8	0.014s
ok  	vendor/golang_org/x/crypto/chacha20poly1305	0.415s
ok  	vendor/golang_org/x/crypto/chacha20poly1305/internal/chacha20	0.017s
ok  	vendor/golang_org/x/crypto/curve25519	0.029s
ok  	vendor/golang_org/x/crypto/poly1305	0.018s
ok  	vendor/golang_org/x/net/http2/hpack	0.023s
ok  	vendor/golang_org/x/net/idna	0.021s
ok  	vendor/golang_org/x/net/lex/httplex	0.017s
ok  	vendor/golang_org/x/net/route	0.036s
ok  	cmd/addr2line	1.145s
ok  	cmd/api	0.015s
ok  	cmd/asm/internal/asm	0.200s
ok  	cmd/asm/internal/lex	0.018s
ok  	cmd/compile	6.837s
ok  	cmd/compile/internal/gc	8.161s
ok  	cmd/compile/internal/ssa	0.116s
ok  	cmd/compile/internal/syntax	0.015s
ok  	cmd/compile/internal/test	0.011s [no tests to run]
ok  	cmd/cover	2.307s
ok  	cmd/doc	0.038s
ok  	cmd/fix	0.021s
ok  	cmd/go	57.802s
ok  	cmd/gofmt	0.068s
ok  	cmd/internal/goobj	0.011s
ok  	cmd/internal/obj	0.011s
ok  	cmd/internal/obj/arm64	0.012s
ok  	cmd/internal/obj/x86	0.012s
ok  	cmd/link	0.014s
ok  	cmd/nm	1.057s
ok  	cmd/objdump	1.428s
ok  	cmd/pack	2.919s
ok  	cmd/trace	0.025s
ok  	cmd/vendor/golang.org/x/arch/arm/armasm	0.016s
ok  	cmd/vendor/golang.org/x/arch/ppc64/ppc64asm	0.014s
ok  	cmd/vendor/golang.org/x/arch/x86/x86asm	0.184s
ok  	cmd/vet	4.194s
ok  	cmd/vet/internal/cfg	0.014s
```
