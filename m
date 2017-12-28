From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 2.6.4.2 -> 2.9.3.1
Date: Thu, 28 Dec 2017 20:13:09 +0000
Message-ID: <33104.c354351374@nixpkgs.nixlore.dev>
In-Reply-To: <33104@nixpkgs.nixlore.dev>
References: <33104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33104#issuecomment-354351374
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you also get this error when running `electrum-ltc`?

```
Exception in thread Thread-6:
Traceback (most recent call last):
  File "/nix/store/hr461qqci171p6k53wwz52ifyp2h9g9l-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/h0cl51fksvgf64il3zci05ldcn72rck4-electrum-ltc-2.9.3.1/lib/python2.7/site-packages/electrum_ltc/interface.py", line 208, in run
    socket = self.get_socket()
  File "/nix/store/h0cl51fksvgf64il3zci05ldcn72rck4-electrum-ltc-2.9.3.1/lib/python2.7/site-packages/electrum_ltc/interface.py", line 123, in get_socket
    s = self.get_simple_socket()
  File "/nix/store/h0cl51fksvgf64il3zci05ldcn72rck4-electrum-ltc-2.9.3.1/lib/python2.7/site-packages/electrum_ltc/interface.py", line 101, in get_simple_socket
    l = socket.getaddrinfo(self.host, self.port, socket.AF_UNSPEC, socket.SOCK_STREAM)
error: [Errno 16] Device or resource busy
```
