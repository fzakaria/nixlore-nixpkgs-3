From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs 1.45.2 transient failures
Date: Tue, 10 Sep 2019 10:08:47 +0000
Message-ID: <65471.c529867937@nixpkgs.nixlore.dev>
In-Reply-To: <65471@nixpkgs.nixlore.dev>
References: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471#issuecomment-529867937
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update the system today and it is still failing:

```
d_fallocate_bigalloc: fallocate sparse files and big files with bigalloc: ok
Creating test_script...
349 tests succeeded     1 tests failed
Tests failed: m_hugefile
make[1]: *** [Makefile:396: test_post] Error 1
make[1]: Leaving directory '/build/e2fsprogs-1.45.3/tests'
make: *** [Makefile:420: check-recursive] Error 1
builder for '/nix/store/xvjgrwscnjmv6kglchy0ph1ws68x0c2l-e2fsprogs-1.45.3.drv' failed with exit code 2
cannot build derivation '/nix/store/q0f7m00hc269w7vksri6b8anrcr3fd0x-libarchive-3.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fdxdfxspxdzr0lbms3wcgigapmrqawy4-cmake-3.15.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5lphgzwxch2a85xj1w9k7xbr2yfxxz7n-aws-sdk-cpp-1.7.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vapypxs4hb81frl2p1clzri19hwl7l9d-brotli-1.0.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/acr7w1m1anm35dmi1awzgfzjcz1sqbab-nix-2.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/acr7w1m1anm35dmi1awzgfzjcz1sqbab-nix-2.3.drv' failed

```
