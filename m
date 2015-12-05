From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: chntpw broken, due to static libc being split out?
Date: Sat, 05 Dec 2015 07:58:21 +0000
Message-ID: <11474.c162159745@nixpkgs.nixlore.dev>
In-Reply-To: <11474@nixpkgs.nixlore.dev>
References: <11474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11474#issuecomment-162159745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I do, I'm getting a linking error.

```
gcc -DUSEOPENSSL -g -I. -I/usr/include -Wall -o chntpw chntpw.o ntreg.o edlib.o libsam.o -L/usr/lib64
/nix/store/2nk952dds3mrpz3spny7d2rzsl0b14fd-binutils-2.23.1-dev/bin/ld: dynamic STT_GNU_IFUNC symbol `strcmp' with pointer equality in `/nix/store/cpsjnimypd5n9hyd4mlma8lv4afd0ypj-glibc-2.21-static/lib/libc.a(strcmp.o)' can not be used when making an executable; recompile with -fPIE and relink with -pie
```

``` diff
diff --git a/pkgs/tools/security/chntpw/default.nix b/pkgs/tools/security/chntpw/default.nix
index 814fb0e..ebeb58f 100644
--- a/pkgs/tools/security/chntpw/default.nix
+++ b/pkgs/tools/security/chntpw/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "1k1cxsj0221dpsqi5yibq2hr7n8xywnicl8yyaicn91y8h2hkqln";
   };

-  buildInputs = [ unzip ];
+  buildInputs = [ unzip stdenv.cc.libc.static ];

   patches = [
     ./00-chntpw-build-arch-autodetect.patch
```
