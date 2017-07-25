From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure building Go 1.7 on Darwin
Date: Tue, 25 Jul 2017 16:26:33 +0000
Message-ID: <27644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27644
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [here](http://hydra.nixos.org/build/56951051/nixlog/1):

```
ok  	image/png	0.057s
ok  	index/suffixarray	0.019s
ok  	internal/singleflight	0.023s
ok  	internal/trace	0.053s
ok  	io	0.029s
ok  	io/ioutil	0.013s
ok  	log	0.015s
ok  	log/syslog	2.091s
ok  	math	0.011s
ok  	math/big	0.307s
ok  	math/cmplx	0.012s
ok  	math/rand	0.074s
ok  	mime	0.017s
ok  	mime/multipart	0.316s
ok  	mime/quotedprintable	0.117s
ok  	net	4.630s
ok  	net/http	12.083s
--- FAIL: TestCopyError (26.47s)
	host_test.go:383: dial tcp 127.0.0.1:50303: getsockopt: operation timed out
2017/07/25 06:46:49 cgi: copy error: past write limit
2017/07/25 06:46:49 cgi: no headers
2017/07/25 06:46:49 cgi: missing required Content-Type in headers
2017/07/25 06:46:49 cgi: no headers
FAIL
FAIL	net/http/cgi	27.288s
ok  	net/http/cookiejar	0.022s
ok  	net/http/fcgi	0.021s
ok  	net/http/httptest	0.046s
ok  	net/http/httptrace	0.013s
ok  	net/http/httputil	0.146s
ok  	net/http/internal	0.012s
ok  	net/internal/socktest	0.010s
ok  	net/mail	0.016s
ok  	net/rpc	0.064s
ok  	net/rpc/jsonrpc	0.048s
ok  	net/smtp	0.148s
ok  	net/textproto	0.015s
ok  	net/url	0.021s
ok  	os	0.485s
ok  	os/exec	0.487s
ok  	os/signal	1.641s
```

That log might go away since I'm going to try to restart the build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27644
