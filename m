From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] standardnotes: use appimageTools instead of appimage-run
Date: Sun, 27 Jan 2019 13:54:19 +0000
Message-ID: <54696.patch.c873eb298157@nixpkgs.nixlore.dev>
In-Reply-To: <54696@nixpkgs.nixlore.dev>
References: <54696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54696/commits/c873eb298157ca889285343a24d5ad050f5d8fd6
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/standardnotes/default.nix          | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
index 454b7ad554ba..b1fc3e895641 100644
--- a/pkgs/applications/editors/standardnotes/default.nix
+++ b/pkgs/applications/editors/standardnotes/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, appimage-run, fetchurl, runtimeShell }:
+{ stdenv, appimageTools, fetchurl }:
 
 let
   version = "3.0.6";
@@ -12,9 +12,7 @@ let
     "i386-linux" = "0czhlbacjks9x8y2w46nzlvk595psqhqw0vl0bvsq7sz768dk0ni";
     "x86_64-linux" = "0haji9h8rrm9yvqdv6i2y6xdd0yhsssjjj83hmf6cb868lwyigsf";
   }.${stdenv.hostPlatform.system};
-in
-
-stdenv.mkDerivation rec {
+in appimageTools.wrapType2 rec {
   name = "standardnotes-${version}";
 
   src = fetchurl {
@@ -22,17 +20,7 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  buildInputs = [ appimage-run ];
-
-  unpackPhase = ":";
-
-  installPhase = ''
-    mkdir -p $out/{bin,share}
-    cp $src $out/share/standardNotes.AppImage
-    echo "#!${runtimeShell}" > $out/bin/standardnotes
-    echo "${appimage-run}/bin/appimage-run $out/share/standardNotes.AppImage" >> $out/bin/standardnotes
-    chmod +x $out/bin/standardnotes $out/share/standardNotes.AppImage
-  '';
+  extraInstallCommands = "ln -s $out/bin/${name} $out/bin/standardnotes";
 
   meta = with stdenv.lib; {
     description = "A simple and private notes app";
