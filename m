From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] music-assistant: 2.11.0rc10 -> 2.11.0
Date: Wed, 30 Sep 2026 16:36:50 +0000
Message-ID: <568727.patch.08b8771808ae@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/08b8771808ae058781630d30df725de122503ce9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163650.VW42Tuu1VHqO2XLsrq0sktukUsjgZLGUXvidF4HZWzQ@z>

Diff: https://github.com/music-assistant/server/compare/2.11.0rc10...2.11.0

Changelog: https://github.com/music-assistant/server/releases/tag/2.11.0
---
 pkgs/by-name/mu/music-assistant/frontend.nix  | 4 ++--
 pkgs/by-name/mu/music-assistant/package.nix   | 9 ++++-----
 pkgs/by-name/mu/music-assistant/providers.nix | 5 +----
 3 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 4b57a408a2cb..22a0be19d787 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "music-assistant-frontend";
-  version = "2.17.401";
+  version = "2.17.405";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "frontend";
     tag = finalAttrs.version;
-    hash = "sha256-YI0PIf5u8ZLMXPk3XcUA5LWNt9LKtW+PKt8NCS7LEQ8=";
+    hash = "sha256-F4OZ2oObCKNpqhFOBfGMMTT8NefIHTn/vG9lfZmDB/8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 3bf1ebcd4d9d..3548be311bd9 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -26,10 +26,10 @@ let
       music-assistant-frontend = final.callPackage ./frontend.nix { };
 
       music-assistant-models = prev.music-assistant-models.overridePythonAttrs (oldAttrs: {
-        version = "1.1.263";
+        version = "1.1.264";
 
         src = oldAttrs.src.override {
-          hash = "sha256-7Tc2tnLZ8rp1aZyqAPUQ4a1fUgndRDmTvRYSqFL6I3A=";
+          hash = "sha256-OGspbX9G2vHeJ7++XlTQRk3fIvl676ixlp55e07w+L8=";
         };
       });
 
@@ -53,14 +53,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.11.0rc10";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-tTh9OpS5oD1+XfMPFcrAf/pyK9r+dXeSSQ5GDRyfs1s=";
+    hash = "sha256-miAMb5/ihIFXdrD6/WsoalxQ7xKPUU2R3vdAqfNz17Y=";
   };
 
   patches = [
@@ -286,7 +286,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/genius_lyrics"
     "tests/providers/hue_entertainment"
     "tests/providers/ibroadcast"
-    "tests/providers/kion_music"
     "tests/providers/lifx_entertainment"
     "tests/providers/nicovideo"
     "tests/providers/qqmusic"
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 6b7d7642c1da..513acca97c8e 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.11.0rc10";
+  version = "2.11.0";
   builtinProviders = [
     "builtin"
     "coverartarchive"
@@ -171,8 +171,6 @@
       ps: with ps; [
         aiojellyfin
       ];
-    kion_music = _: [
-    ]; # missing yandex-music
     lastfm_recommendations = _: [
     ];
     lastfm_scrobble =
@@ -437,7 +435,6 @@
     "genius_lyrics"
     "hue_entertainment"
     "ibroadcast"
-    "kion_music"
     "lifx_entertainment"
     "nicovideo"
     "qqmusic"
