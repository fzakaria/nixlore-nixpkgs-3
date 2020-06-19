From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: init at 23.0.2
Date: Fri, 19 Jun 2020 11:12:04 +0000
Message-ID: <87738.c646578865@nixpkgs.nixlore.dev>
In-Reply-To: <87738@nixpkgs.nixlore.dev>
References: <87738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87738#issuecomment-646578865
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I've once again engaged myself testing this pkg update (`nix-build -A erlangR23`).
It still took several hours. And sadly fails in my case with the following:

```
.
.
.
PASS: test-token 5 /token/slot
FAIL: test-token 6 /token/not-writable
# test-token: assertion failed (!p11_token_is_writable (token))
# test-token: in test_not_writable() at test-token.c:244
PASS: test-token 7 /token/writable-no-exist
.
.
.
============================================================================
Testsuite summary for p11-kit 0.23.20
============================================================================
# TOTAL: 760
# PASS:  759
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
.
.
.
make: *** [Makefile:5597: check] Error 2
builder for '/nix/store/803rqd0q2jg7lz849m4bac8rvdbjy8px-p11-kit-0.23.20.drv' failed with exit code 2
cannot build derivation '/nix/store/7cwdbcaa3yrzq67rywbbxrhmwdbiypa8-gnutls-3.6.14.drv': 1 dependencies couldn't be built
building '/nix/store/z1wcl91b3kq25pxbjpi11vcdj1p7iwsk-pciutils-3.6.4.drv'...
cannot build derivation '/nix/store/068w0wak5i116j318qqqbnw4yykjq71g-cups-2.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/33k1rl87nyv6nkfw7r1izkgni44zlwk9-libmicrohttpd-0.9.70.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vkamia2j9bz7krfvbkhgynzskrw0vnph-gtk+-2.24.32.drv': 1 dependencies couldn't be built
building '/nix/store/79iza9ciamvd95fx21x0yjgxv9ym9xdf-rhash-1.3.9.drv'...
cannot build derivation '/nix/store/lajlbs76h1ay0gbx20g0xybbbndkbmr7-systemd-245.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/savm10xhvgbkj0f4mdinpzm218wb6cgq-erlang-23.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/savm10xhvgbkj0f4mdinpzm218wb6cgq-erlang-23.0.2.drv' failed
```

I think I'm doing something wrong in my pkgs maintaining setup.
It shouldn't take that long to build Erlang anyway, should it?
