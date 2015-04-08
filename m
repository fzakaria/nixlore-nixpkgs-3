From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libev` and `python2.7-gevent` broken on darwin
Date: Wed, 08 Apr 2015 18:59:34 +0000
Message-ID: <7275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7275
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error below occurs in the build phase.

```
/nix/store/hp0qay3fp5w87lrl185n35wsmrm3f061-bash-4.3-p33/bin/bash ./libtool
--tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.     -g -O3 -c -o ev.lo ev.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -g -O3 -c ev.c  -fno-common -DPIC
-o .libs/ev.o
ev.c:483:48: warning: '/*' within block comment [-Wcomment]
/*#define MIN_INTERVAL  0.00000095367431640625 /* 1/2**20, good till 2200 */

error: '_Noreturn' keyword must precede function declarator
  ecb_inline void ecb_unreachable (void) ecb_noreturn;
                                           ^~~~~~~~~~~~
                                             _Noreturn
:832:26: note: expanded from macro 'ecb_noreturn'
  #define ecb_noreturn   _Noreturn
                           ^
```

I guess it's because `stdenv.darwin` use clang and clang use C11 by default.
So, I tried the following patch and succeeded in build.

``` diff
diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index 90cab2c..7dc5c6b 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -7,6 +7,7 @@ stdenv.mkDerivation rec {
     url = "http://dist.schmorp.de/libev/${name}.tar.gz";
     sha256 = "1jyw7qbl0spxqa0dccj9x1jsw7cj7szff43cq4acmklnra4mzz48";
   };
+  CFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-std=gnu99";
   meta = {
     description = "A high-performance event loop/event model with lots of features";
     maintainers = [ stdenv.lib.maintainers.raskin ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1682f49..017a31a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5160,6 +5160,7 @@ let
     patches = [ ../development/python-modules/gevent_sslwrap.patch ];

     buildInputs = with self; [ pkgs.libev ];
+    CFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-std=gnu99";
     propagatedBuildInputs = optionals (!isPyPy) [ self.greenlet ];

     meta = with stdenv.lib; {

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7275
