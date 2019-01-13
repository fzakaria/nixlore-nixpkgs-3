From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] wget: disable feature responsible for CVE-2018-20483
Date: Sun, 13 Jan 2019 21:13:45 +0000
Message-ID: <52979.c453866137@nixpkgs.nixlore.dev>
In-Reply-To: <52979@nixpkgs.nixlore.dev>
References: <52979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52979#issuecomment-453866137
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't using only [the patch that changes the `xattr` behaviour](http://git.savannah.gnu.org/cgit/wget.git/commit/?id=3cdfb594cf75f11cdbb9702ac5e856c332ccacfa) be fine with regards to (1) not changing the behaviour of currently having `--xattr` be on by default and (2) fixing the behaviour in a not-really-surprising way? (I don't actually know for sure; it's why I'm asking.)

```diff
diff --git a/pkgs/tools/networking/wget/default.nix b/pkgs/tools/networking/wget/default.nix
index da655f1dbaa..989b08d9857 100644
--- a/pkgs/tools/networking/wget/default.nix
+++ b/pkgs/tools/networking/wget/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, gettext, pkgconfig, perl
+{ stdenv, fetchurl, fetchpatch, gettext, pkgconfig, perl
 , libidn2, zlib, pcre, libuuid, libiconv, libintl
 , IOSocketSSL, LWP, python3, lzip
 , libpsl ? null
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./remove-runtime-dep-on-openssl-headers.patch
+    (fetchpatch {
+      url = "http://git.savannah.gnu.org/cgit/wget.git/patch/?id=3cdfb594cf75f11cdbb9702ac5e856c332ccacfa";
+      sha256 = "1rvd4mykbqdsdxvbnhgc9k1bnqwvhvz29cnv2idmf6g0w6vp385h";
+    })
   ];
 
   preConfigure = ''
@@ -35,7 +39,6 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional stdenv.isDarwin perl;
 
   configureFlags = [
-    (stdenv.lib.enableFeature false "xattr")  # CVE-2018-20483 fixed in 1.20.1
     (stdenv.lib.withFeatureAs (openssl != null) "ssl" "openssl")
   ];
 
```
