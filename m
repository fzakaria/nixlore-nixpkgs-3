From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] firefox-wrapper: Get rid of name argument
Date: Sun, 24 Nov 2019 17:31:14 +0000
Message-ID: <74057.patch.d34d84a61da7@nixpkgs.nixlore.dev>
In-Reply-To: <74057@nixpkgs.nixlore.dev>
References: <74057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74057/commits/d34d84a61da7cf332e470b65ab05f2d995026090
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only pname + version is supported now. (Both are still optional,
however.)
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 5 ++---
 pkgs/top-level/all-packages.nix                           | 3 ---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 69061cd08080..4901d694f49f 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -19,9 +19,8 @@ browser:
 let
   wrapper =
     { browserName ? browser.browserName or (lib.getName browser)
-    , name ? browserName + "-" + lib.getVersion browser # TODO delete, it's just for compat
-    , pname ? lib.getName name
-    , version ? lib.getVersion name
+    , pname ? browserName
+    , version ? lib.getVersion browser
     , desktopName ? # browserName with first letter capitalized
       (lib.toUpper (lib.substring 0 1 browserName) + lib.substring 1 (-1) browserName)
     , nameSuffix ? ""
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4a3bcc0582f..c973fe37fac9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18867,7 +18867,6 @@ in
   firefox-bin = wrapFirefox firefox-bin-unwrapped {
     browserName = "firefox";
     pname = "firefox-bin";
-    version = lib.getVersion firefox-bin-unwrapped;
     desktopName = "Firefox";
   };
 
@@ -18881,7 +18880,6 @@ in
   firefox-beta-bin = res.wrapFirefox firefox-beta-bin-unwrapped {
     browserName = "firefox";
     pname = "firefox-beta-bin";
-    version = lib.getVersion firefox-beta-bin-unwrapped;
     desktopName = "Firefox Beta";
   };
 
@@ -18896,7 +18894,6 @@ in
     browserName = "firefox";
     nameSuffix = "-devedition";
     pname = "firefox-devedition-bin";
-    version = lib.getVersion firefox-devedition-bin-unwrapped;
     desktopName = "Firefox DevEdition";
   };
 
