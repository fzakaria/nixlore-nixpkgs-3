From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-applications: 17.12.2 -> 17.12.3
Date: Sat, 17 Mar 2018 17:36:48 +0000
Message-ID: <36869.c373938416@nixpkgs.nixlore.dev>
In-Reply-To: <36869@nixpkgs.nixlore.dev>
References: <36869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36869#issuecomment-373938416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36869&attempt_id=1b7ca816-0b38-40a2-9bbf-76068be9e27f)

Attempted: tests.plasma5

Partial log (click to expand)
```
intproto.cpp: In member function 'INT_TEMPLATES_STRUCT* tesseract::Classify::ReadIntTemplates(FILE*)':
intproto.cpp:1011:12: warning: ignoring return value of 'size_t fread(void*, size_t, size_t, FILE*)', declared with attribute warn_unused_result [-Wunused-result]
       fread(&Class->font_set_id, sizeof(int), 1, File);
       ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O2 -DNDEBUG -I../cutil -I../ccutil -I../ccstruct -I../dict -I../viewer  -I/nix/store/r1ravrfmqnsh2fbzadwnscwclyjrw3n8-leptonica-1.74.1/include/leptonica -I/nix/store/x3i8pz2h5k0f8bicxfpijq2l1v4k2rkr-pango-1.40.14-dev/include/pango-1.0 -I/nix/store/0v1df0w5y9hh1c522662wj0xgwsdc054-glib-2.54.3-dev/include/glib-2.0 -I/nix/store/0a7p1pxiv56fxnszw5nfrp8w5zcl6imd-glib-2.54.3/lib/glib-2.0/include -I/nix/store/sxyg4ydnaydyi7v5ik0nqrsh9iih0a7a-cairo-1.14.10-dev/include/cairo -I/nix/store/xy79vwmf7k14a75gkzwak1pdikpfqd0b-freetype-2.7.1-dev/include/freetype2 -I/nix/store/xy79vwmf7k14a75gkzwak1pdikpfqd0b-freetype-2.7.1-dev/include  -g -O2 -std=c++11 -c -o kdtree.lo kdtree.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O2 -DNDEBUG -I../cutil -I../ccutil -I../ccstruct -I../dict -I../viewer -I/nix/store/r1ravrfmqnsh2fbzadwnscwclyjrw3n8-leptonica-1.74.1/include/leptonica -I/nix/store/x3i8pz2h5k0f8bicxfpijq2l1v4k2rkr-pango-1.40.14-dev/include/pango-1.0 -I/nix/store/0v1df0w5y9hh1c522662wj0xgwsdc054-glib-2.54.3-dev/include/glib-2.0 -I/nix/store/0a7p1pxiv56fxnszw5nfrp8w5zcl6imd-glib-2.54.3/lib/glib-2.0/include -I/nix/store/sxyg4ydnaydyi7v5ik0nqrsh9iih0a7a-cairo-1.14.10-dev/include/cairo -I/nix/store/xy79vwmf7k14a75gkzwak1pdikpfqd0b-freetype-2.7.1-dev/include/freetype2 -I/nix/store/xy79vwmf7k14a75gkzwak1pdikpfqd0b-freetype-2.7.1-dev/include -g -O2 -std=c++11 -c kdtree.cpp  -fPIC -DPIC -o .libs/kdtree.o
building of '/nix/store/9gc04rcgzqwdq812vyyjyi77pyghwpa8-tesseract-4.00.00alpha-git-20170410.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/l27093v9i9yz775j6dfiis41yy8mflj2-nixos-test-driver-plasma5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gd82353c4my2p1y22rcgr6pj6rc2wcf6-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gd82353c4my2p1y22rcgr6pj6rc2wcf6-vm-test-run-plasma5.drv' failed
```
