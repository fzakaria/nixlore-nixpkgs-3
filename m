From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] ollama: 0.40.22 -> 0.40.25
Date: Mon, 21 Dec 2026 21:34:22 +0000
Message-ID: <605724.patch.9b50f132eabb@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/9b50f132eabb6c7371e590a03490e66a837e833f
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ollama/ollama/compare/v0.40.22...v0.40.25

Changelog: https://github.com/ollama/ollama/releases/tag/v0.40.25
---
 pkgs/by-name/ol/ollama/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 7f7c949d4f25..76fb8451ab94 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -112,12 +112,12 @@ let
   # vendored in-tree. Pre-stage the pin (tracks upstream's
   # `LLAMA_CPP_VERSION` file) so the FetchContent step uses our copy
   # instead of trying to clone over the network in the sandbox.
-  llamaCppVersion = "b13085";
+  llamaCppVersion = "b13494";
   llamaCppSrc = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = llamaCppVersion;
-    hash = "sha256-g48L4XlzRq3ONWpZj0LrO69j5eWQRiQHFCT2wgD8vTc=";
+    hash = "sha256-Lt0bIYPCXhpVRQcklbKRCo7PI39TA6Xj9puKFk4hkhw=";
   };
 
   wrapperOptions = [
@@ -153,7 +153,7 @@ let
 in
 goBuild (finalAttrs: {
   pname = "ollama";
-  version = "0.40.22";
+  version = "0.40.25";
 
   __structuredAttrs = true;
 
@@ -161,10 +161,10 @@ goBuild (finalAttrs: {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uk1kQPYOdrcMJlZAIKwBcbn8LALEKEnQIcsMtkBz3As=";
+    hash = "sha256-oLco1kukcbqOFHXA2uEacrK2PgUupjJYtIL3f1gjLSw=";
   };
 
-  vendorHash = "sha256-uve9hwFUf+AJC05tu8R5jii6llDGyEe3ZCxnnvede78=";
+  vendorHash = "sha256-UHzfIaiEKZJ2woVBxlrk6fr9jtYO5oziC3ZObU2k1aQ=";
   proxyVendor = true;
 
   env =
