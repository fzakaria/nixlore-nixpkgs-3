From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] wrapBrowser: Add extraFlags parameter
Date: Thu, 20 Feb 2014 14:46:44 +0000
Message-ID: <1798.patch.d6c0b7aa8c04@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/d6c0b7aa8c041eaebb2f5c0e5c2aa878451b34b9
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 .../networking/browsers/browser-wrapper/wrapper.nix          | 5 +++--
 pkgs/top-level/all-packages.nix                              | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix b/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
index ffbc4259f2aa..862cff4481a2 100644
--- a/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
+++ b/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, browser, makeDesktopItem, makeWrapper, plugins, libs, gtk_modules
-, browserName, desktopName, nameSuffix, icon, binPath
+, browserName, desktopName, nameSuffix, icon, binPath, extraFlags
 }:
 
 let p = builtins.parseDrvName browser.name; in
@@ -32,7 +32,8 @@ stdenv.mkDerivation {
         --suffix-each LD_LIBRARY_PATH ':' "$libs" \
         --suffix-each GTK_PATH ':' "$gtk_modules" \
         --suffix-each LD_PRELOAD ':' "$(cat $(filterExisting $(addSuffix /extra-ld-preload $plugins)))" \
-        --prefix-contents PATH ':' "$(filterExisting $(addSuffix /extra-bin-path $plugins))"
+        --prefix-contents PATH ':' "$(filterExisting $(addSuffix /extra-bin-path $plugins))" \
+        --add-flags "${extraFlags}"
 
     mkdir -p $out/share/applications
     cp $desktopItem/share/applications/* $out/share/applications
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45f6f80a8fa0..214dae07b936 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9229,7 +9229,8 @@ let
     };
 
   wrapBrowser =
-    { browser, browserName, desktopName, icon, nameSuffix ? "", binPath ? "${browser}/bin/${browserName}" }:
+    { browser, browserName, desktopName, icon, nameSuffix ? ""
+    , binPath ? "${browser}/bin/${browserName}", extraFlags ? "" }:
     let
       cfg = stdenv.lib.attrByPath [ browserName ] {} config;
       enableAdobeFlash = cfg.enableAdobeFlash or false;
@@ -9237,7 +9238,7 @@ let
     in
     import ../applications/networking/browsers/browser-wrapper/wrapper.nix {
       inherit stdenv lib makeWrapper makeDesktopItem browser browserName;
-      inherit desktopName nameSuffix icon binPath;
+      inherit desktopName nameSuffix icon binPath extraFlags;
       plugins =
          assert !(enableGnash && enableAdobeFlash);
          ([ ]
