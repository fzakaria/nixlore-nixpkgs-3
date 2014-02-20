From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] chromiumWrapper: Add support for pepper plugins
Date: Thu, 20 Feb 2014 14:46:45 +0000
Message-ID: <1798.patch.fd0af47845db@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/fd0af47845dbf1635964058ca84e2c24268c82d8
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 pkgs/top-level/all-packages.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 214dae07b936..a30c1fee8b61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9213,13 +9213,19 @@ let
 
   wordnet = callPackage ../applications/misc/wordnet { };
 
-  wrapChromium = browser: wrapBrowser {
-    inherit browser;
+  wrapChromium = browser: let
+    cfg = stdenv.lib.attrByPath [ browser.packageName ] {} config;
+    pepperPlugins = [];
+    pepperFlags = toString (map (x: x.pepperFlags) pepperPlugins);
     browserName = browser.packageName;
-    desktopName = "Chromium";
-    icon = "${browser}/share/icons/hicolor/48x48/apps/${browser.packageName}.png";
-    binPath = "${browser}/${browser.binPath}";
-  };
+  in
+    wrapBrowser {
+      inherit browser browserName;
+      desktopName = "Chromium";
+      icon = "${browser}/share/icons/hicolor/48x48/apps/${browserName}.png";
+      binPath = "${browser}/${browser.binPath}";
+      extraFlags = pepperFlags;
+    };
 
   wrapFirefox =
     { browser, browserName ? "firefox", desktopName ? "Firefox", nameSuffix ? ""
