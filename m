From: "be7a" <bela.stoyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix GSettings schema bug
Date: Sat, 07 Mar 2020 14:44:11 +0000
Message-ID: <81976.patch.d95b166336ed@nixpkgs.nixlore.dev>
In-Reply-To: <81976@nixpkgs.nixlore.dev>
References: <81976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81976/commits/d95b166336edf6bea4626d9bf0c700edc76a5091
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/sia-ui/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/sia-ui/default.nix b/pkgs/applications/blockchains/sia-ui/default.nix
index 75aad5b80996..d8b86b3e0b09 100644
--- a/pkgs/applications/blockchains/sia-ui/default.nix
+++ b/pkgs/applications/blockchains/sia-ui/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeDesktopItem, appimageTools }:
+{ stdenv, fetchurl, makeDesktopItem, appimageTools, gtk3 }:
 
 let
   pname = "sia-ui";
@@ -10,9 +10,14 @@ let
     sha256 = "3ab7905f9075dd6a80953d1427bbc99ce1fc48f60d135bcfb136dcd267b11671";
   };
 
+  xdg_dirs = builtins.concatStringsSep ":" [
+    "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+  ];
+
   appimageContents = appimageTools.extractType2 {
     inherit name src;
   };
+
 in appimageTools.wrapType2 rec {
   inherit name src;
 
@@ -24,6 +29,10 @@ in appimageTools.wrapType2 rec {
       --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
 
+   profile = ''
+    export XDG_DATA_DIRS="${xdg_dirs}''${XDG_DATA_DIRS:+:"''$XDG_DATA_DIRS"}"
+  '';
+
   meta = with stdenv.lib; {
     description = "A electron webapp to manage and interface with the Sia daemon";
     homepage = "https://sia.tech/";
