From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Make invidious use Nix-packaged lsquic
Date: Thu, 29 Aug 2019 00:44:34 +0000
Message-ID: <67664.patch.82b0737b1f6d@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/82b0737b1f6dfcd6bb833b865a0db5e7889853da
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lsquic/default.nix |  1 +
 pkgs/servers/invidious/default.nix            | 21 +++++++++++++++----
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/lsquic/default.nix b/pkgs/development/libraries/lsquic/default.nix
index 9f76eb406cfb..288b3c6ff80c 100644
--- a/pkgs/development/libraries/lsquic/default.nix
+++ b/pkgs/development/libraries/lsquic/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
     sha256 = "1kkb32svbi493f9wlwc9wbg2ydq1kr0gjpalmp39ngf18lv20bad";
     fetchSubmodules = true;
   };
+  passthru.boringssl = boringssl';
   postPatch = ''
     patchShebangs src/liblsquic/gen-verstrs.pl
   '';
diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 72d8dbfed471..193e91811878 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -1,4 +1,7 @@
-{ lib, crystal, fetchgit, git, libxml2, sqlite, openssl, librsvg, writeText }:
+{ lib, crystal, pkgconfig, fetchgit, git, libxml2, sqlite, openssl, librsvg, writeText, lsquic }:
+let
+  inherit (lsquic) boringssl;
+in
 crystal.buildCrystalPackage rec {
   pname = "invidious";
   version = "0.20.1";
@@ -6,12 +9,22 @@ crystal.buildCrystalPackage rec {
   src = fetchgit {
     url = "https://github.com/omarroth/invidious.git";
     rev = version;
-    sha256 = "17il5mmmz5960aask63wv8vyy3hkyrq30ak5vzdql9pwcmdf6zs8";
+    sha256 = "0sb6nnf9r27cvg41zsssjybg4j20013izn0d5ffvk12panzznpc0";
     # Needed for extracting commit history, as well as for git version embedding
     deepClone = true;
   };
 
-  nativeBuildInputs = [ git ];
+  nativeBuildInputs = [ git pkgconfig ];
+
+  postConfigure = ''
+    cp -rL lib lib2
+    rm lib
+    mv lib2 lib
+    chmod +w -R lib
+    cp ${boringssl}/lib/libcrypto.a lib/lsquic/src/lsquic/ext
+    cp ${boringssl}/lib/libssl.a lib/lsquic/src/lsquic/ext
+    cp ${lsquic}/lib/liblsquic.a lib/lsquic/src/lsquic/ext
+  '';
 
   postPatch = ''
     # Patch the assets and locales paths to be absolute
@@ -32,7 +45,7 @@ crystal.buildCrystalPackage rec {
   crystalBinaries.invidious.src = "src/invidious.cr";
   crystalBinaries.invidious.options = [ ];
 
-  buildInputs = [ libxml2 sqlite openssl ];
+  buildInputs = [ libxml2 sqlite lsquic boringssl ];
 
   postInstall = ''
     mkdir -p $out/nix-support/invidious $out/share/invidious/config
