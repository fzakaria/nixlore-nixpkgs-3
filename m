From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] audiobookshelf: 3.0.0 -> 3.0.1
Date: Thu, 24 Dec 2026 09:41:58 +0000
Message-ID: <606832.patch.0cbd9522c62b@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/0cbd9522c62bd02c762ec494c1f662b0ddf40cbd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094158.8b3iwlSrqCq8rnJR9fpICJfYjopdNhCOgry2RPDGv_Y@z>

(cherry picked from commit d9cebdec6a04c179914838fe3b531ca484244ae3)
---
 pkgs/by-name/au/audiobookshelf/client.nix  | 4 ++--
 pkgs/by-name/au/audiobookshelf/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index becd1bc16228..d136de4d6a4a 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "audiobookshelf-client";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "audiobookshelf";
     repo = "audiobookshelf-client-react";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AgS5IWV6s8KQGlZI/a+k9a+GHz8QaZ4YacbG/DaWBEs=";
+    hash = "sha256-LZHoo6Q93e2K+6heXYyYbwPG3Iaii+z/kJaj1gjNFt0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 4bbc73e0dc9e..03731ef84b99 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -17,16 +17,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "audiobookshelf";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "advplyr";
     repo = "audiobookshelf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bRQns+79WG+PelWxA3wsxaBkzHfUoLa04WtnzGFH3RI=";
+    hash = "sha256-3xp0IRxbfTFfgxSN80zLD76Gu0MbNZ/moykCObF/MFc=";
   };
 
-  npmDepsHash = "sha256-QcZjB38/Ok4SnCn6zU0IPmdtfkNeJAt0sMFwX7p27rQ=";
+  npmDepsHash = "sha256-ClxMU1tTC78GZbY/85oW4LkHDtkSD0i3r2jIlOhNolg=";
 
   nodejs = nodejs_24;
 
