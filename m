From: "Brayden Willenborg" <github@willenborg.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hprotoc: fix broken build
Date: Wed, 11 Dec 2019 02:02:29 +0000
Message-ID: <75473.patch.f43fd567b875@nixpkgs.nixlore.dev>
In-Reply-To: <75473@nixpkgs.nixlore.dev>
References: <75473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75473/commits/f43fd567b8751fa96a756ce3b6c5779e0dcf3ae7
X-GitHub-Login: braydenjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix.yaml               |  2 +-
 .../haskell-modules/hackage-packages.nix         | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 48263695f466..f84553eb987e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -940,6 +940,7 @@ default-package-overrides:
   - hp2pretty ==0.9
   - hpack ==0.31.2
   - hpack-dhall ==0.5.2
+  - hprotoc ==2.4.13
   - hquantlib-time ==0.0.4.1
   - hreader ==1.1.0
   - hreader-lens ==0.1.3.0
@@ -5960,7 +5961,6 @@ broken-packages:
   - HPong
   - hpqtypes
   - hpqtypes-extras
-  - hprotoc
   - hprotoc-fork
   - hprox
   - hps
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8c09bd83891f..27b34a346347 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -124072,7 +124072,7 @@ self: {
   "hprotoc" = callPackage
     ({ mkDerivation, alex, array, base, binary, bytestring, containers
      , directory, filepath, haskell-src-exts, mtl, parsec
-     , protocol-buffers, protocol-buffers-descriptor, utf8-string
+     , protocol-buffers_2_4_13, protocol-buffers-descriptor_2_4_13, utf8-string
      }:
      mkDerivation {
        pname = "hprotoc";
@@ -124082,20 +124082,20 @@ self: {
        isExecutable = true;
        libraryHaskellDepends = [
          array base binary bytestring containers directory filepath
-         haskell-src-exts mtl parsec protocol-buffers
-         protocol-buffers-descriptor utf8-string
+         haskell-src-exts mtl parsec protocol-buffers_2_4_13
+         protocol-buffers-descriptor_2_4_13 utf8-string
        ];
        libraryToolDepends = [ alex ];
        executableHaskellDepends = [
          array base binary bytestring containers directory filepath
-         haskell-src-exts mtl parsec protocol-buffers
-         protocol-buffers-descriptor utf8-string
+         haskell-src-exts mtl parsec protocol-buffers_2_4_13
+         protocol-buffers-descriptor_2_4_13 utf8-string
        ];
        executableToolDepends = [ alex ];
        description = "Parse Google Protocol Buffer specifications";
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
+       broken = false;
      }) {};
 
   "hprotoc-fork" = callPackage
@@ -194154,14 +194154,14 @@ self: {
      }) {};
 
   "protocol-buffers-descriptor_2_4_13" = callPackage
-    ({ mkDerivation, base, bytestring, containers, protocol-buffers }:
+    ({ mkDerivation, base, bytestring, containers, protocol-buffers_2_4_13 }:
      mkDerivation {
        pname = "protocol-buffers-descriptor";
        version = "2.4.13";
        sha256 = "1c3aiysjlk7r02l5902iq020iasiswk9c1mvf4f9h1yijba4x4fp";
        enableSeparateDataOutput = true;
        libraryHaskellDepends = [
-         base bytestring containers protocol-buffers
+         base bytestring containers protocol-buffers_2_4_13
        ];
        description = "Text.DescriptorProto.Options and code generated from the Google Protocol Buffer specification";
        license = stdenv.lib.licenses.bsd3;
