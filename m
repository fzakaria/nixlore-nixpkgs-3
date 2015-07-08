From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] ECL: Strip manual configure patching and regeneration as it doesn't work anyway
Date: Wed, 08 Jul 2015 16:15:39 +0000
Message-ID: <8708.patch.5210b4c7a82c@nixpkgs.nixlore.dev>
In-Reply-To: <8708@nixpkgs.nixlore.dev>
References: <8708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8708/commits/5210b4c7a82c3dc46826a7faf53e574645566f7d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ecl/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index bb57ebbfa875..851459ad7d96 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -26,14 +26,6 @@ stdenv.mkDerivation {
   src = fetchurl {
     inherit (s) url sha256;
   };
-  patches = [ ./libffi-prefix.patch ];
-  preConfigure = ''
-    (cd src ; libtoolize -f)
-    (cd src ; autoheader -f)
-    (cd src ; aclocal)
-    (cd src ; automake --add-missing -c)
-    (cd src ; autoconf -f)
-  '';
   configureFlags = [
     "--enable-threads"
     "--with-gmp-prefix=${gmp}"
