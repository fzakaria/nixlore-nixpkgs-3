From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntp-4.2.8p9 fails to build against libressl
Date: Thu, 01 Dec 2016 17:33:33 +0000
Message-ID: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
For the last few days (on my grsecurity-enabled system -- which seems to be the cause of most such failures), my `nixos-rebuild build`s have been failing with the ntp package:
```
...
[lots of build output]
...
env CCACHE_DISABLE=1 gcc -DHAVE_CONFIG_H -I.  -I./../include -I./../lib/isc/include -I./../lib/isc/pthreads/include -I./../lib/isc/unix/include -I./libopts -I./libevent/include -I./libevent/include -I/nix/store/h2rci49qj04dzwdjrg05jii31xssd3b9-libressl-2.4.4-dev/include  -ffunction-sections -fdata-sections -Wall -Wcast-align -Wcast-qual -Wmissing-prototypes -Wpointer-arith -Wshadow -Winit-self -Wstrict-overflow   -Wno-strict-prototypes -g -O2 -c version.c -o version.o
  CCLD     sntp
libsntp.a(crypto.o): In function `make_mac':
/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9/sntp/crypto.c:31: undefined reference to `EVP_MD_CTX_new'
/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9/sntp/crypto.c:36: undefined reference to `EVP_MD_CTX_free'
../libntp/libntp.a(ssl_init.o): In function `keytype_from_text':
/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9/libntp/ssl_init.c:116: undefined reference to `EVP_MD_CTX_new'
/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9/libntp/ssl_init.c:119: undefined reference to `EVP_MD_CTX_free'
collect2: error: ld returned 1 exit status
make[4]: *** [Makefile:896: sntp] Error 1
make[4]: Leaving directory '/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9/sntp'
make[3]: *** [Makefile:1057: all-recursive] Error 1
make[3]: Leaving directory '/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9/sntp'
make[2]: *** [Makefile:685: all] Error 2
make[2]: Leaving directory '/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9/sntp'
make[1]: *** [Makefile:667: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-ntp-4.2.8p9.drv-0/ntp-4.2.8p9'
make: *** [Makefile:599: all] Error 2
builder for ‘/nix/store/av8bvv753ka8kfalavmikcxydx5hp481-ntp-4.2.8p9.drv’ failed with exit code 2
...
```
* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.03.git.d3a7404 (Gorilla)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.4`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.03.git.d3a7404"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20843
