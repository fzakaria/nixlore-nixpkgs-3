From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.10.15 -> 2.10.16
Date: Sat, 12 Dec 2026 16:32:02 +0000
Message-ID: <601418.patch.ecf313f61c0f@nixpkgs.nixlore.dev>
In-Reply-To: <601418@nixpkgs.nixlore.dev>
References: <601418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601418/commits/ecf313f61c0f232fd094837a1150cb33fc38f31b
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212163202.6Ub_iGo3dD4yOPOioqeHUBfeaQYP2IDFd0JX6xjSgFk@z>

---
 pkgs/by-name/mu/music-assistant/package.nix   | 6 ++++--
 pkgs/by-name/mu/music-assistant/providers.nix | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 2ce787ae70be..8c569580728e 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -82,14 +82,14 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.15";
+  version = "2.10.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-qbF/zTb3GYAMmGb9jQ6EAvT4zbgVQsnR3qvh7ngIaaA=";
+    hash = "sha256-Xz9WqN4bT9Tv5ULIDfDkrZnI5AK3aqC8VRxFhw4Zh6A=";
   };
 
   patches = [
@@ -196,6 +196,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       librosa
       markdownify
       mashumaro
+      meteorjson
+      meteorjson-orjson
       modern-colorthief
       music-assistant-frontend
       music-assistant-models
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 218a5d90ff61..0d8261146c2f 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.15";
+  version = "2.10.16";
   builtins = [
     "builtin"
     "coverartarchive"
