From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: 8.38.0 -> 8.39.1
Date: Fri, 18 Dec 2026 15:15:36 +0000
Message-ID: <604255.patch.22f65bd2edaa@nixpkgs.nixlore.dev>
In-Reply-To: <604255@nixpkgs.nixlore.dev>
References: <604255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604255/commits/22f65bd2edaa5c75169c50e8b4db6ddb07ad4a60
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop/libsignal-node.nix   |  6 +++---
 pkgs/by-name/si/signal-desktop/package.nix          | 10 +++++-----
 pkgs/by-name/si/signal-desktop/ringrtc.nix          |  6 +++---
 pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix |  4 ++--
 pkgs/by-name/si/signal-desktop/webrtc-sources.json  |  4 ++--
 5 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/libsignal-node.nix b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
index 37267b8e390b..21dae8727dd8 100644
--- a/pkgs/by-name/si/signal-desktop/libsignal-node.nix
+++ b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
@@ -12,7 +12,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-node";
-  version = "0.108.8";
+  version = "0.109.3";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U05q3soqpCF3VfqY9h7UN/PugtWuGOaE8852/UUrFIQ=";
+    hash = "sha256-m7gul7wLD0pD+zniaFJPDhAj3LAe7UIejWrGGlJD4HQ=";
   };
 
-  cargoHash = "sha256-KJEO3vDi4W+vdw4Ebw3ebzQpKSxO/chi7aIhdqMam6g=";
+  cargoHash = "sha256-3zwL5rewR8bUwlEcqOPiOCgSW13AmLWrfr8rrvMyM6E=";
 
   nativeBuildInputs = [
     python3
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index e05362f6b923..a40f16ce886a 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -45,13 +45,13 @@ let
   webrtc = callPackage ./webrtc.nix { ringrtcSrc = ringrtc.src; };
   ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
 
-  version = "8.38.0";
+  version = "8.39.1";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
     tag = "v${version}";
-    hash = "sha256-s0xowRIj8GM3EqHND8hAzFxCeg9wrtSontS40pS1cYQ=";
+    hash = "sha256-muXczN9awi36axyAEC1VVeMOXSyBvdCD+C2/sfeB7RI=";
     # Emoji font files will be added in `postPatch` if `withAppleEmojis` is enabled. They
     # are fetched separately below.
     postFetch = ''
@@ -87,7 +87,7 @@ let
         pnpm config set fetch-timeout 300000
       '';
       fetcherVersion = 5;
-      hash = "sha256-ZSYTGYP3MQJZU2WrVXreXriTQKNGj1pQw9JpwEPjFGA=";
+      hash = "sha256-q69i4gs0ToiMGSqFjPBWxmaSf3wuGbKdR3YMFDCNVmc=";
     };
 
     nativeBuildInputs = [
@@ -190,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpm config set fetch-timeout 300000
     '';
     fetcherVersion = 5;
-    hash = "sha256-ZSYTGYP3MQJZU2WrVXreXriTQKNGj1pQw9JpwEPjFGA=";
+    hash = "sha256-q69i4gs0ToiMGSqFjPBWxmaSf3wuGbKdR3YMFDCNVmc=";
   };
 
   env = {
@@ -198,7 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
     SIGNAL_ENV = "production";
     # Signal enforces that builds expire 90 days after the last source code change to disallow sending messages from older versions.
     # We set the source-changed date to match the corresponding upstream release date.
-    SOURCE_DATE_EPOCH = 1796940474;
+    SOURCE_DATE_EPOCH = 1797543703;
   };
 
   preBuild = ''
diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index bf4fa4a9e62c..d5432a84e90b 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -19,7 +19,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringrtc";
-  version = "2.76.0";
+  version = "2.77.0";
 
   __structuredAttrs = true;
 
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "signalapp";
     repo = "ringrtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HbnPX37zyO2+OJAcOMNVzw7Jbmu2atc9dQGWtgGSRGQ=";
+    hash = "sha256-dLVoTDQtH6jRUpischaBBywkVnbIda8jwhITa8QAjIo=";
   };
 
-  cargoHash = "sha256-/G2HvDH7cdeIRfjbFzo4OXYKNlxXmV+enVj58TJHt8U=";
+  cargoHash = "sha256-NwpIhWAmUhn2MFoxbgZTc82q20rr/3zsC9t1QWbP/aU=";
 
   preConfigure = ''
     # Check for matching webrtc version
diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
index 4f6782c0bbda..e58916954425 100644
--- a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
+++ b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "node-sqlcipher";
-  version = "4.1.0";
+  version = "4.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "signalapp";
     repo = "node-sqlcipher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-llNSPeZG3gpajxdu+RAyoNhMQThhl9qPFdS9SfipYHs=";
+    hash = "sha256-7udA5KLFX+C1J1dshYJKCatj4Akz4iexGhCeCo/+q0Y=";
   };
 
   pnpmDeps = fetchPnpmDeps {
diff --git a/pkgs/by-name/si/signal-desktop/webrtc-sources.json b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
index c662c9734638..bf8ae576b4fb 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc-sources.json
+++ b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
@@ -1,10 +1,10 @@
 {
     "src": {
         "args": {
-            "hash": "sha256-t0xzvQXUHNd3uMiN341QAVXF87waKTRCOFVYQnqxfAs=",
+            "hash": "sha256-J2qSChJYRSSilC1XSGrhIkoH8NTqtx4MGY0sZypVAtA=",
             "owner": "signalapp",
             "repo": "webrtc",
-            "tag": "8037f"
+            "tag": "8037h"
         },
         "fetcher": "fetchFromGitHub"
     },
