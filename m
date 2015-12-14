From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-user-spark: 0.1.0.0 -> 0.2.0.3
Date: Mon, 14 Dec 2015 01:28:20 +0000
Message-ID: <11694.patch.618414ff46c6@nixpkgs.nixlore.dev>
In-Reply-To: <11694@nixpkgs.nixlore.dev>
References: <11694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11694/commits/618414ff46c69bdd29294f2db79a890648b9fdb2
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/super_user_spark/default.nix         | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/super_user_spark/default.nix b/pkgs/applications/misc/super_user_spark/default.nix
index 73a9e343df9b..0b89e6a61528 100644
--- a/pkgs/applications/misc/super_user_spark/default.nix
+++ b/pkgs/applications/misc/super_user_spark/default.nix
@@ -1,33 +1,31 @@
-{ mkDerivation, fetchurl, ghc, aeson, aeson-pretty, base, binary, bytestring
-, directory, filepath, HTF, HUnit, mtl, parsec, process, shelly
-, stdenv, text, transformers, unix, xdg-basedir
-, happy
+{ mkDerivation, aeson, aeson-pretty, base, binary, bytestring
+, directory, fetchgit, filepath, HTF, HUnit, mtl
+, optparse-applicative, parsec, process, shelly, stdenv, text
+, transformers, unix, zlib
 }:
-
-mkDerivation rec {
+mkDerivation {
   pname = "super-user-spark";
-  version = "0.1.0.0";
-
-  src = fetchurl {
-    url = "https://github.com/NorfairKing/super-user-spark/archive/v0.1.tar.gz";
-    sha256 = "90258cb2d38f35b03867fdf82dbd49500cdec04f3cf05d0eaa18592cb44fe13f";
+  version = "0.2.0.3";
+  src = fetchgit {
+    url = "https://github.com/NorfairKing/super-user-spark";
+    sha256 = "718b6760e76377aa37b145d0dff690b293325b510ce05d239c4fa28538420931";
+    rev = "a7d132f7631649c3a093ede286e66f78e9793fba";
   };
-
   isLibrary = false;
   isExecutable = true;
-  jailbreak = true;
-
-  buildDepends = [
+  executableHaskellDepends = [
     aeson aeson-pretty base binary bytestring directory filepath HTF
-    mtl parsec process shelly text transformers unix xdg-basedir happy
+    mtl optparse-applicative parsec process shelly text transformers
+    unix zlib
   ];
-  testDepends = [
+  testHaskellDepends = [
     aeson aeson-pretty base binary bytestring directory filepath HTF
-    HUnit mtl parsec process shelly text transformers unix xdg-basedir
+    HUnit mtl optparse-applicative parsec process shelly text
+    transformers unix zlib
   ];
+  jailbreak = true;
+  description = "Configure your dotfile deployment with a DSL";
   license = stdenv.lib.licenses.mit;
   homepage = "https://github.com/NorfairKing/super-user-spark";
-  description = "A safe way to never worry about your beautifully configured system again";
-  platforms = ghc.meta.platforms;
   maintainers = [ stdenv.lib.maintainers.badi ];
 }
