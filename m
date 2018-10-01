From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tetra-gtk-theme: simplify a bit
Date: Mon, 01 Oct 2018 19:04:33 +0000
Message-ID: <47617.patch.894872c96ab4@nixpkgs.nixlore.dev>
In-Reply-To: <47617@nixpkgs.nixlore.dev>
References: <47617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47617/commits/894872c96ab4e800b538ba28a19826908a4912dd
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/tetra/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/themes/tetra/default.nix b/pkgs/misc/themes/tetra/default.nix
index f899ddd8717d..079cf19440bb 100644
--- a/pkgs/misc/themes/tetra/default.nix
+++ b/pkgs/misc/themes/tetra/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, gtk3, sassc, optipng, inkscape, which }:
+{ stdenv, fetchFromGitHub, gtk3, sassc }:
 
 let
   pname = "tetra-gtk-theme";
@@ -20,14 +20,15 @@ stdenv.mkDerivation rec {
     export HOME="$NIX_BUILD_ROOT"
   '';
 
-  nativeBuildInputs = [ sassc optipng inkscape which ];
+  nativeBuildInputs = [ sassc ];
   buildInputs = [ gtk3 ];
 
   postPatch = "patchShebangs .";
 
-  buildPhase = "./render-assets.sh";
-
-  installPhase = "./install.sh -d $out";
+  installPhase = ''
+    mkdir -p $out/share/themes
+    ./install.sh -d $out/share/themes
+  '';
 
   meta = with stdenv.lib; {
     description = "Adwaita-based gtk+ theme with design influence from elementary OS and Vertex gtk+ theme.";
