From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] sqsh: fix darwin build
Date: Sun, 28 Aug 2016 19:42:44 +0000
Message-ID: <18063.patch.1b6c485d3313@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063/commits/1b6c485d3313f451dbb54d36d832b9362be1d969
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sqsh/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/sqsh/default.nix b/pkgs/development/tools/sqsh/default.nix
index 7c9d70528d5b..ff1b0949868c 100644
--- a/pkgs/development/tools/sqsh/default.nix
+++ b/pkgs/development/tools/sqsh/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, freetds, readline }:
+{ stdenv, fetchurl, freetds, readline, libiconv }:
 
 stdenv.mkDerivation rec {
   version = "2.5.16.1";
@@ -9,6 +9,13 @@ stdenv.mkDerivation rec {
     sha256 = "1wi0hdmhk7l8nrz4j3kaa177mmxyklmzhj7sq1gj4q6fb8v1yr6n";
   };
 
+  NIX_CFLAGS_COMPILE = "-DHAVE_STRERROR";
+
+  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace configure \
+      --replace libct.so libct.dylib
+  '';
+
   preConfigure =
     ''
     export SYBASE=${freetds}
@@ -17,6 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     freetds
     readline
+    libiconv
   ];
 
   meta = {
