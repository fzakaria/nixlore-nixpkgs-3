From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anydesk: add update script
Date: Mon, 24 Feb 2020 20:33:07 +0000
Message-ID: <80979.patch.1b0b1e7695d4@nixpkgs.nixlore.dev>
In-Reply-To: <80979@nixpkgs.nixlore.dev>
References: <80979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80979/commits/1b0b1e7695d46d193238aad6865ec51cf577f05f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/anydesk/default.nix           |  7 +++++++
 .../networking/remote/anydesk/update.sh             | 13 +++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/networking/remote/anydesk/update.sh

diff --git a/pkgs/applications/networking/remote/anydesk/default.nix b/pkgs/applications/networking/remote/anydesk/default.nix
index 8b194e53b445..8debd9a9309b 100644
--- a/pkgs/applications/networking/remote/anydesk/default.nix
+++ b/pkgs/applications/networking/remote/anydesk/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, makeWrapper, makeDesktopItem
 , atk, cairo, gdk-pixbuf, glib, gnome2, gtk2, libGLU, libGL, pango, xorg
 , lsb-release, freetype, fontconfig, polkit, polkit_gnome
+, bash, curl, common-updater-scripts, writeShellScriptBin, nix-prefetch-scripts
 , pulseaudio }:
 
 let
@@ -79,6 +80,12 @@ in stdenv.mkDerivation rec {
       --subst-var out
   '';
 
+  passthru = {
+    updateScript = [
+      "env" "PATH=$PATH:${stdenv.lib.makeBinPath [ nix-prefetch-scripts bash curl common-updater-scripts (writeShellScriptBin "update-anydesk" (builtins.readFile ./update.sh)) ]}" "update-anydesk"
+    ];
+  };
+
   meta = with stdenv.lib; {
     inherit description;
     homepage = https://www.anydesk.com;
diff --git a/pkgs/applications/networking/remote/anydesk/update.sh b/pkgs/applications/networking/remote/anydesk/update.sh
new file mode 100644
index 000000000000..715b744f2bca
--- /dev/null
+++ b/pkgs/applications/networking/remote/anydesk/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env bash
+
+URL_amd64=$(curl -s https://anydesk.com/en/downloads/linux | grep "https://[a-z0-9._/-]*_amd64.deb" -o | uniq)
+URL_i386=$(curl -s https://anydesk.com/en/downloads/linux | grep "https://[a-z0-9._/-]*_i386.deb" -o | uniq)
+
+HASH_amd64=$(nix-prefetch-url "$URL_amd64")
+HASH_i386=$(nix-prefetch-url "$URL_i386")
+
+VERSION=$(echo "$URL_amd64" | grep "[0-9]*\.[0-9]*\.[0-9]*" -o)
+
+sed "s|x86_64-linux *= .*|x86_64-linux = \"$HASH_amd64\";|" -i default.nix
+sed "s|i386-linux *= .*|i386-linux   = \"$HASH_amd64\";|" -i default.nix
+sed "s|version = .*|version = \"$VERSION\";|" -i default.nix
