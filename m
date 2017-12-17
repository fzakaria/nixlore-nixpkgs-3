From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox: lock electron to 1.7.5
Date: Sun, 17 Dec 2017 16:53:32 +0000
Message-ID: <32765.patch.2a58b1ec908a@nixpkgs.nixlore.dev>
In-Reply-To: <32765@nixpkgs.nixlore.dev>
References: <32765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32765/commits/2a58b1ec908a3cc463de9cee44a3a81e2dbb88d3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/rambox/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
index a601db8c8da5..036349e2140b 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, newScope, makeWrapper, electron, xdg_utils, makeDesktopItem
+{ stdenv, newScope, makeWrapper, electron, xdg_utils, fetchurl, makeDesktopItem
 , auth0ClientID ? "0spuNKfIGeLAQ_Iki9t3fGxbfJl3k8SU"
 , auth0Domain ? "nixpkgs.auth0.com"
 , disableTooltips ? false }:
@@ -12,6 +12,17 @@ let
     };
     sencha = callPackage ./sencha {};
   };
+  # https://github.com/NixOS/nixpkgs/pull/32741#issuecomment-352203170
+  electron_1_7 = electron.overrideAttrs (oldAttrs: rec {
+    version = "1.7.5";
+    name = "electron-${version}";
+    src = fetchurl {
+      url = "https://github.com/electron/electron/releases/download/v${version}/electron-v${version}-linux-x64.zip";
+      sha256 = "1z1dzk6d2mfyms8lj8g6jn76m52izbd1d7c05k8h88m1syfsgav5";
+      name = "${name}.zip";
+    };
+    meta.platforms = [ "x86_64-linux" ];
+  });
   desktopItem = makeDesktopItem rec {
     name = "Rambox";
     exec = "rambox";
@@ -32,7 +43,7 @@ stdenv.mkDerivation {
   unpackPhase = ":";
 
   installPhase = ''
-    makeWrapper ${electron}/bin/electron $out/bin/rambox \
+    makeWrapper ${electron_1_7}/bin/electron $out/bin/rambox \
       --add-flags "${rambox-bare} --without-update" \
       --prefix PATH : ${xdg_utils}/bin
     mkdir -p $out/share/applications
