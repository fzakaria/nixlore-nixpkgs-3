From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.4.8 -> 2.5.0
Date: Thu, 17 Dec 2026 20:34:34 +0000
Message-ID: <603917.patch.69522370be35@nixpkgs.nixlore.dev>
In-Reply-To: <603917@nixpkgs.nixlore.dev>
References: <603917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603917/commits/69522370be35afc952028c551f39bc4b12cae370
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   |  7 ++---
 pkgs/by-name/ka/kazumi/package.nix       |  4 +--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 37 ++++++++++++------------
 3 files changed, 23 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index a719a629bd2b..37394d451ad5 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,8 +1,7 @@
 {
   "audio_service_mpris": "sha256-g+RP5iCXAyjTLs9xqfFS5Qa+SAMm9alYRuGmoRuEN20=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
-  "desktop_webview_window": "sha256-33jAu2QVHYJoXp8Kgl9HJTccCd/YwBRO6MVXNgRARVU=",
-  "media_kit": "sha256-DBLN7wog5uoFpjCnGY/m+ag2JEJ06FkMxfjF0iE4LwU=",
-  "media_kit_video": "sha256-DBLN7wog5uoFpjCnGY/m+ag2JEJ06FkMxfjF0iE4LwU=",
-  "webview_windows": "sha256-BCj9yXUN/qkfmIK4o1VX+vErT3ckfUcxxR0AtTq9lwI="
+  "media_kit": "sha256-HUcsg1ZoyvLZnybyE+zxZgzxotI2UgxzQM1hhO73PHU=",
+  "media_kit_video": "sha256-HUcsg1ZoyvLZnybyE+zxZgzxotI2UgxzQM1hhO73PHU=",
+  "webview_windows": "sha256-B6FHPBj8lb5RLoDfeJuSCuccVFx3VS6/DiiGSwYGS7Q="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 88dffeaf6680..d92976810ef7 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -25,13 +25,13 @@
 }:
 
 let
-  version = "2.4.8";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-sbKeevnRgbnq0IqbkzRaL49OkwODUdU2zKyClsaO2dk=";
+    hash = "sha256-r1HA4suKvd2AnC61WB5ZgI7M+8vk+LGpXK/jY9Aos/c=";
   };
 
   echDeps = lib.importJSON ./ech-http-deps.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 773a8a38ca7f..9f352281fc1e 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -81,7 +81,7 @@
       "version": "1.0.5"
     },
     "archive": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "archive",
         "sha256": "a96e8b390886ee8abb49b7bd3ac8df6f451c621619f52a26e815fdcf568959ff",
@@ -462,17 +462,6 @@
       "source": "hosted",
       "version": "0.7.15"
     },
-    "desktop_webview_window": {
-      "dependency": "direct main",
-      "description": {
-        "path": ".",
-        "ref": "8b0d1a625795f2ec679f844349e11f77249f41b0",
-        "resolved-ref": "8b0d1a625795f2ec679f844349e11f77249f41b0",
-        "url": "https://github.com/Predidit/linux_webview_window.git"
-      },
-      "source": "git",
-      "version": "0.2.4"
-    },
     "dio": {
       "dependency": "direct main",
       "description": {
@@ -1261,8 +1250,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
-        "resolved-ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
+        "ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
+        "resolved-ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1272,8 +1261,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
-        "resolved-ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
+        "ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
+        "resolved-ref": "f8f6cd518b8ae96d1f322dc7a17b2b321b0c2779",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2335,12 +2324,22 @@
       "source": "hosted",
       "version": "1.2.2"
     },
+    "webkit_webview": {
+      "dependency": "direct main",
+      "description": {
+        "name": "webkit_webview",
+        "sha256": "b7308a640eaf6f761189bf689eb857b7e01fc8735704ff58b8ec7ef02559e71d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.0"
+    },
     "webview_windows": {
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "2b3306d2bfb9f22cbb328743b60e547cf50f0c3c",
-        "resolved-ref": "2b3306d2bfb9f22cbb328743b60e547cf50f0c3c",
+        "ref": "742668be8b0ff3c6990431d5cd89c4fd521b598c",
+        "resolved-ref": "742668be8b0ff3c6990431d5cd89c4fd521b598c",
         "url": "https://github.com/Predidit/flutter-webview-windows.git"
       },
       "source": "git",
@@ -2429,6 +2428,6 @@
   },
   "sdks": {
     "dart": ">=3.13.0-0 <4.0.0",
-    "flutter": ">=3.50.2"
+    "flutter": ">=3.50.3"
   }
 }
