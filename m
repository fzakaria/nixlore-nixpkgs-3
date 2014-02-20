From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] chromiumWrapper: Use wrapBrowser instead of wrapFirefox
Date: Thu, 20 Feb 2014 14:46:43 +0000
Message-ID: <1798.patch.4cc7a2cf66e8@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/4cc7a2cf66e8d91e840c214ddf0115562e821f0d
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 .../networking/browsers/browser-wrapper/wrapper.nix       | 8 ++++----
 .../applications/networking/browsers/chromium/default.nix | 7 ++++---
 pkgs/top-level/all-packages.nix                           | 8 +++++---
 3 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix b/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
index 6a00dfcd8c19..ffbc4259f2aa 100644
--- a/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
+++ b/pkgs/applications/networking/browsers/browser-wrapper/wrapper.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, browser, makeDesktopItem, makeWrapper, plugins, libs, gtk_modules
-, browserName, desktopName, nameSuffix, icon
+, browserName, desktopName, nameSuffix, icon, binPath
 }:
 
 let p = builtins.parseDrvName browser.name; in
@@ -20,13 +20,13 @@ stdenv.mkDerivation {
   buildInputs = [makeWrapper];
 
   buildCommand = ''
-    if [ ! -x "${browser}/bin/${browserName}" ]
+    if [ ! -x "${binPath}" ]
     then
-        echo "cannot find executable file \`${browser}/bin/${browserName}'"
+        echo "cannot find executable file \`${binPath}'"
         exit 1
     fi
 
-    makeWrapper "${browser}/bin/${browserName}" \
+    makeWrapper "${binPath}" \
         "$out/bin/${browserName}${nameSuffix}" \
         --suffix-each MOZ_PLUGIN_PATH ':' "$plugins" \
         --suffix-each LD_LIBRARY_PATH ':' "$libs" \
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index baf67371769d..b97d57e810dc 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -153,6 +153,7 @@ let
   buildType = "Release";
   buildPath = "out/${buildType}";
   libExecPath = "$out/libexec/${packageName}";
+  binPath = "libexec/${packageName}/${packageName}";
   sandboxPath = "${sandbox}/bin/${packageName}_sandbox";
 
 in stdenv.mkDerivation rec {
@@ -249,10 +250,10 @@ in stdenv.mkDerivation rec {
     cp -vR "${buildPath}/locales" "${buildPath}/resources" "${libExecPath}/"
     cp -v ${buildPath}/libffmpegsumo.so "${libExecPath}/"
 
-    cp -v "${buildPath}/chrome" "${libExecPath}/${packageName}"
+    cp -v "${buildPath}/chrome" "$out/${binPath}"
 
     mkdir -vp "$out/bin"
-    makeWrapper "${libExecPath}/${packageName}" "$out/bin/${packageName}"
+    makeWrapper "$out/${binPath}" "$out/bin/${packageName}"
 
     mkdir -vp "$out/share/man/man1"
     cp -v "${buildPath}/chrome.1" "$out/share/man/man1/${packageName}.1"
@@ -269,7 +270,7 @@ in stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit sandbox;
+    inherit sandbox binPath;
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64909b20ce01..45f6f80a8fa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9213,11 +9213,12 @@ let
 
   wordnet = callPackage ../applications/misc/wordnet { };
 
-  wrapChromium = browser: wrapFirefox {
+  wrapChromium = browser: wrapBrowser {
     inherit browser;
     browserName = browser.packageName;
     desktopName = "Chromium";
     icon = "${browser}/share/icons/hicolor/48x48/apps/${browser.packageName}.png";
+    binPath = "${browser}/${browser.binPath}";
   };
 
   wrapFirefox =
@@ -9228,14 +9229,15 @@ let
     };
 
   wrapBrowser =
-    { browser, browserName, desktopName, icon, nameSuffix ? "" }:
+    { browser, browserName, desktopName, icon, nameSuffix ? "", binPath ? "${browser}/bin/${browserName}" }:
     let
       cfg = stdenv.lib.attrByPath [ browserName ] {} config;
       enableAdobeFlash = cfg.enableAdobeFlash or false;
       enableGnash = cfg.enableGnash or false;
     in
     import ../applications/networking/browsers/browser-wrapper/wrapper.nix {
-      inherit stdenv lib makeWrapper makeDesktopItem browser browserName desktopName nameSuffix icon;
+      inherit stdenv lib makeWrapper makeDesktopItem browser browserName;
+      inherit desktopName nameSuffix icon binPath;
       plugins =
          assert !(enableGnash && enableAdobeFlash);
          ([ ]
