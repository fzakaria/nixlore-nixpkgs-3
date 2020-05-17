From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] processing: s/fetchTarball/fetchzip, s/xlibs/xorg
Date: Sun, 17 May 2020 22:26:56 +0000
Message-ID: <88034.patch.0256514bc919@nixpkgs.nixlore.dev>
In-Reply-To: <88034@nixpkgs.nixlore.dev>
References: <88034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88034/commits/0256514bc9198bd906ff41e3160325b111745408
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Louis Bettens <lourkeur@users.noreply.github.com>

Use fetchzip instead of fetchTarball

Co-authored-by: Louis Bettens <lourkeur@users.noreply.github.com>

Use xorg instead of xlibs

Use xorg instead of xlibs

Use xorg instead of xlibs
---
 pkgs/applications/graphics/processing/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
index d4bf45f8ca1a..cbff2ab1bf5d 100644
--- a/pkgs/applications/graphics/processing/default.nix
+++ b/pkgs/applications/graphics/processing/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, lib, jdk, patchelf, makeWrapper, xlibs, zip, unzip, rsync
+{ stdenv, lib, jdk, patchelf, makeWrapper, xorg, zip, unzip, rsync, fetchzip
 , xdg_utils ? null, gsettings-desktop-schemas ? null }:
 let
   arch = "linux64";
-  libs = (with xlibs; [ libXext libX11 libXrender libXtst libXi libXxf86vm ]);
+  libs = (with xorg; [ libXext libX11 libXrender libXtst libXi libXxf86vm ]);
 in stdenv.mkDerivation rec {
   pname = "processing";
   version = "3.5.4";
 
-  src = fetchTarball {
+  src = fetchzip {
     url = "https://download.processing.org/${pname}-${version}-${arch}.tgz";
     sha256 = "0fqjsa1j05wriwpa7fzvv2rxhhsz6ixqzf52syxr4z74j3wkxk8k";
   };
@@ -95,7 +95,7 @@ in stdenv.mkDerivation rec {
           "--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
         } \
         --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=lcd" \
-        --prefix LD_LIBRARY_PATH : "${xlibs.libXxf86vm}/lib"
+        --prefix LD_LIBRARY_PATH : "${xorg.libXxf86vm}/lib"
     done
   '' + (lib.optionalString (xdg_utils != null) ''
     # See: $out/processing/install.sh
