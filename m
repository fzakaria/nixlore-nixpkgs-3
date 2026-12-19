From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] playwright: 1.65.2 -> 1.66.1
Date: Sat, 19 Dec 2026 13:41:34 +0000
Message-ID: <604659.patch.fedc4d9b7954@nixpkgs.nixlore.dev>
In-Reply-To: <604659@nixpkgs.nixlore.dev>
References: <604659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604659/commits/fedc4d9b7954bb802eb68e6d8b17e2fc9420c7d4
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/microsoft/playwright/releases/tag/v1.66.0
https://github.com/microsoft/playwright/releases/tag/v1.66.1
---
 pkgs/development/web/playwright/browsers.json     | 15 ++++++++-------
 .../web/playwright/chromium-headless-shell.nix    |  6 +++---
 pkgs/development/web/playwright/chromium.nix      |  6 +++---
 pkgs/development/web/playwright/driver.nix        |  6 +++---
 pkgs/development/web/playwright/firefox.nix       |  6 +++---
 pkgs/development/web/playwright/webkit.nix        |  6 +++---
 6 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/web/playwright/browsers.json b/pkgs/development/web/playwright/browsers.json
index b9e543e5da47..21978874661b 100644
--- a/pkgs/development/web/playwright/browsers.json
+++ b/pkgs/development/web/playwright/browsers.json
@@ -2,23 +2,24 @@
   "comment": "This file is kept up to date via update.sh",
   "browsers": {
     "chromium": {
-      "revision": "1255",
-      "browserVersion": "159.0.8154.6",
+      "revision": "1260",
+      "browserVersion": "161.0.8219.4",
       "title": "Chrome for Testing"
     },
     "chromium-headless-shell": {
-      "revision": "1255",
-      "browserVersion": "159.0.8154.6",
+      "revision": "1260",
+      "browserVersion": "161.0.8219.4",
       "title": "Chrome Headless Shell"
     },
     "firefox": {
-      "revision": "1572",
-      "browserVersion": "159.0",
+      "revision": "1589",
+      "browserVersion": "162.0.1",
       "title": "Firefox"
     },
     "webkit": {
-      "revision": "2388",
+      "revision": "2413",
       "browserVersion": "27.2",
+      "baseHash": "89ba57fa07876230a8da067603e79e30281af544",
       "title": "WebKit"
     },
     "ffmpeg": {
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 44f97c89e119..1168a756c133 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -36,8 +36,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-pcaNqbYfyrcgiDvpZJKSpVzF1byesfwDzJBNk5Srh9Q=";
-          aarch64-linux = "sha256-vbPWUHPvfEnL432TlPN76AjOn9OQaGVU6DY7IvTmcvo=";
+          x86_64-linux = "sha256-kGQaXNm/B7d/oaRlcJixfL9LZDy+YG1G8PBjDF61THA=";
+          aarch64-linux = "sha256-9TJMSLAYlfJEJWhNDpRo/N/ImHF9to0W0Vrmbk/l/w8=";
         }
         .${system} or throwSystem;
     };
@@ -72,7 +72,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-KVBu5W3+034PE+391pr4DzDbpoO+Ce3xP08tgmdveJM=";
+        aarch64-darwin = "sha256-RBm2Y0/3Q023tkelC9s4IX896LN35d4Qyuyhab+JBUk=";
       }
       .${system} or throwSystem;
   };
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index 64390b66453b..f2d4616ff721 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -63,8 +63,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-Gddc4+P4EfMzyIYeS4mTFXaXEqIuwCW1Ko17/Mnzmfk=";
-          aarch64-linux = "sha256-GWGci/UOA0YzUSTpLkfIMJ+O86jlXHncXQCRx22dGZg=";
+          x86_64-linux = "sha256-+WvEvuHW0N4mLBj6W4S/aOpHYQKZelA6hAMvm0H5nq8=";
+          aarch64-linux = "sha256-gGNuybqVqeovunpVpa+dxIsIW7cImHiEdqnohJCl184=";
         }
         .${system} or throwSystem;
     };
@@ -130,7 +130,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-eDKWZd9qOqZIbjrXypzDMh3ivvJwZI75+NzCVlHw8CA=";
+        aarch64-darwin = "sha256-qNcESJ1pNKZN6/VcS2zl/32yqTN7U1E8cVEm+PR1Kxw=";
       }
       .${system} or throwSystem;
   };
diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 950042286816..92f1758a3882 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -19,13 +19,13 @@ let
   throwSystem = throw "Unsupported system: ${system}";
   browsersJSON = (lib.importJSON ./browsers.json).browsers;
 
-  version = "1.65.2";
+  version = "1.66.1";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright";
     rev = "v${version}";
-    hash = "sha256-K4fYfy97KEOmuJ+QuhjNfdyvBXpQXFeUl3R7ebV+3nw=";
+    hash = "sha256-5cAfF19tW3CgEpExj0CPM2HYC/Mr3eLyknX3bN8c/hQ=";
   };
 
   playwright = buildNpmPackage {
@@ -33,7 +33,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}"; # update.sh depends on sourceRoot presence
-    npmDepsHash = "sha256-aNe1ExFxRM7zhDDPStyVHU+DCXECYDDS5GbwD4ia+Fo=";
+    npmDepsHash = "sha256-EPtcKJBgD7coBfIIj5GyeayH3dluWa9HkUcm2p2P/0c=";
 
     nativeBuildInputs = [
       cacert
diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
index 92e9e1d90253..d274b8052465 100644
--- a/pkgs/development/web/playwright/firefox.nix
+++ b/pkgs/development/web/playwright/firefox.nix
@@ -19,8 +19,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-ucbiiO5F8NJAkELa5fkPtmrUEbJ/EgQzJSAEeLpjAqQ=";
-          aarch64-linux = "sha256-H2WU+P1XuXrSs2qZwNIkAOP2o5KS76SvALEZ/YuEHSs=";
+          x86_64-linux = "sha256-gx2cdLtxi2EGZvdh/clnkoNRgLWBzsU+NsUi5m+3sXo=";
+          aarch64-linux = "sha256-z92Uij3N5kHQ+DLil5ZJR3dEjO8Gm40MMdaHX/HhPUE=";
         }
         .${system} or throwSystem;
     };
@@ -42,7 +42,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-Hb3JLggEQzrNFGrmCQHN4QbGQXCifHL6SYOtQtVLPH4=";
+        aarch64-darwin = "sha256-ZksoMusFlMS0i60but+ugMf5gTjBqoSaFHeC/OyhkK4=";
       }
       .${system} or throwSystem;
   };
diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index 5e25806c36eb..5ada53036948 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -130,8 +130,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-k/US+kNcu52gtDop/T9hFIlWiVZ9qiMAfrvZHHvUwOw=";
-          aarch64-linux = "sha256-ZuWcqYlwUbzN0u2HXy+RrTH5PFAXhn1JWi3nWIt6hwo=";
+          x86_64-linux = "sha256-F0Mpf+ns2DYWACTM/kXOI37lXkf5nrZRU30DstitJSA=";
+          aarch64-linux = "sha256-0ZCIRHzu04FBRk9T8XL/7OZmziXaUM9o8x542tzGdnE=";
         }
         .${system} or throwSystem;
     };
@@ -206,7 +206,7 @@ let
     inherit (download) url stripRoot;
     hash =
       {
-        aarch64-darwin = "sha256-SF87SDhsGdJUWbUY1AFoTWi+AURiOmksP7cr5+poCFA=";
+        aarch64-darwin = "sha256-WRP8N2eZkYXeMBsLkHCksouafa2lL/VBII18BvCcPmk=";
       }
       .${system} or throwSystem;
   };
