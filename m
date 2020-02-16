From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tewi-font: generate otb and split output
Date: Sun, 16 Feb 2020 14:02:16 +0000
Message-ID: <80270.patch.128030139e5a@nixpkgs.nixlore.dev>
In-Reply-To: <80270@nixpkgs.nixlore.dev>
References: <80270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80270/commits/128030139e5aea981d308708005cfb81ebb8676a
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tewi/default.nix | 28 +++++++++++++++++++++++-----
 pkgs/top-level/all-packages.nix  |  3 ++-
 2 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/tewi/default.nix b/pkgs/data/fonts/tewi/default.nix
index c3c88dd08c4b..6245032246c9 100644
--- a/pkgs/data/fonts/tewi/default.nix
+++ b/pkgs/data/fonts/tewi/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchFromGitHub, python3, bdftopcf, mkfontscale }:
+{ stdenv, fetchFromGitHub, python3
+, bdftopcf, mkfontscale
+, libfaketime, fonttosfnt
+}:
 
 stdenv.mkDerivation rec {
   pname = "tewi-font";
@@ -11,12 +14,12 @@ stdenv.mkDerivation rec {
     sha256 = "1axv9bv10xlcmgfyjh3z5kn5fkg3m6n1kskcs5hvlmyb6m1zk91j";
   };
 
-  nativeBuildInputs = [ python3 bdftopcf mkfontscale ];
+  nativeBuildInputs =
+    [ python3 bdftopcf mkfontscale
+      libfaketime fonttosfnt
+    ];
 
   postPatch = ''
-    # do not update fontconfig cache
-    sed '32,33d' -i Makefile
-
     # make gzip deterministic
     sed 's/gzip -9/gzip -9 -n/g' -i Makefile
 
@@ -24,12 +27,27 @@ stdenv.mkDerivation rec {
     patchShebangs scripts/merge
   '';
 
+  postBuild = ''
+    # convert bdf fonts to otb
+    for i in *.bdf; do
+      name=$(basename "$i" .bdf)
+      faketime -f "1970-01-01 00:00:01" \
+      fonttosfnt -v -o "$name.otb" "$i"
+    done
+  '';
+
   installPhase = ''
     fontDir="$out/share/fonts/misc"
     install -m 644 -D out/* -t "$fontDir"
     mkfontdir "$fontDir"
+
+    fontDir="$otb/share/fonts/misc"
+    install -m 644 -D *.otb -t "$fontDir"
+    mkfontdir "$fontDir"
   '';
 
+  outputs = [ "out" "otb" ];
+
   meta = with stdenv.lib; {
     description = "A nice bitmap font, readable even at small sizes";
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8192f56c1be..135e059186de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25475,7 +25475,8 @@ in
 
   tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
 
-  tewi-font = callPackage ../data/fonts/tewi  {};
+  tewi-font = callPackage ../data/fonts/tewi
+    { inherit (buildPackages.xorg) fonttosfnt mkfontscale; };
 
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
