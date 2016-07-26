From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chessx: 1.3.2 -> 1.4.0
Date: Tue, 26 Jul 2016 09:47:01 +0000
Message-ID: <17270.patch.dc492ef00af3@nixpkgs.nixlore.dev>
In-Reply-To: <17270@nixpkgs.nixlore.dev>
References: <17270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17270/commits/dc492ef00af33ab38d892d4a790db84a83cdc8ad
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/chessx/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/chessx/default.nix b/pkgs/games/chessx/default.nix
index 345840af2493..404b3b90d7cd 100644
--- a/pkgs/games/chessx/default.nix
+++ b/pkgs/games/chessx/default.nix
@@ -1,10 +1,10 @@
 { stdenv, pkgconfig, zlib, qtbase, qtsvg, qttools, qtmultimedia, qmakeHook, fetchurl }:
 stdenv.mkDerivation rec {
   name = "chessx-${version}";
-  version = "1.3.2";
+  version = "1.4.0";
   src = fetchurl {
     url = "mirror://sourceforge/chessx/chessx-${version}.tgz";
-    sha256 = "b136cf56d37d34867cdb9538176e1703b14f61b3384885b6f100580d0af0a3ff";
+    sha256 = "1x10c9idj2qks8xk9dy7aw3alc5w7z1kvv6dnahs0428j0sp4a74";
   };
   buildInputs = [
    stdenv
@@ -19,10 +19,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
   installPhase = ''
+      runHook preInstall
       mkdir -p "$out/bin"
       mkdir -p "$out/share/applications"
       cp -pr release/chessx "$out/bin"
       cp -pr unix/chessx.desktop "$out/share/applications"
+      runHook postInstall
   '';
 
   meta = with stdenv.lib; {
@@ -30,6 +32,5 @@ stdenv.mkDerivation rec {
     description = "ChessX allows you to browse and analyse chess games";
     license = licenses.gpl2;
     maintainers = [maintainers.luispedro];
-    broken = true;
   };
 }
