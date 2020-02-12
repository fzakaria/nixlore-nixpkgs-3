From: "ysengrimm" <ysengrimm@grimmbart.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update polar-bookshelf and fix executable name
Date: Wed, 12 Feb 2020 22:04:05 +0000
Message-ID: <79947.patch.60f57cd0f731@nixpkgs.nixlore.dev>
In-Reply-To: <79947@nixpkgs.nixlore.dev>
References: <79947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79947/commits/60f57cd0f7317aabbc64227ffe3250336ce32cc3
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index 8413f8c8f102..9f0a0927bc5e 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation rec {
   pname = "polar-bookshelf";
-  version = "1.13.10";
+  version = "1.90.18";
 
   # fetching a .deb because there's no easy way to package this Electron app
   src = fetchurl {
     url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
-    sha256 = "1bxcyf6n2m5x1z8ic6kzskinyyc6lh6nj0bycbwc524n6ms5j99p";
+    sha256 = "1yl679szhb38a4dkb0aviyyp5qi7sc5vxhpjrrzzkrbzqrgnx1x2";
   };
 
   buildInputs = [
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     wrapGAppsHook
     autoPatchelfHook
-    makeWrapper
     dpkg
   ];
 
@@ -69,7 +68,7 @@ stdenv.mkDerivation rec {
 
     mv usr/share/* $out/share/
 
-    ln -s $out/share/polar-bookshelf/polar-bookshelf $out/bin/polar-bookshelf
+    ln -s $out/share/polar-bookshelf/polar-bookshelf.bin $out/bin/polar-bookshelf
 
     # Correct desktop file `Exec`
     substituteInPlace $out/share/applications/polar-bookshelf.desktop \
