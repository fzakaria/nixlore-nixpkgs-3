From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama-cpu: 0.40.25 -> 0.40.26
Date: Fri, 25 Dec 2026 03:56:59 +0000
Message-ID: <607122.patch.eb0e0ca7ddfa@nixpkgs.nixlore.dev>
In-Reply-To: <607122@nixpkgs.nixlore.dev>
References: <607122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607122/commits/eb0e0ca7ddfaf4cf72cca8a0c2032cbf4273f275
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 76fb8451ab94..9b47c5393acf 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -112,12 +112,12 @@ let
   # vendored in-tree. Pre-stage the pin (tracks upstream's
   # `LLAMA_CPP_VERSION` file) so the FetchContent step uses our copy
   # instead of trying to clone over the network in the sandbox.
-  llamaCppVersion = "b13494";
+  llamaCppVersion = "b13665";
   llamaCppSrc = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = llamaCppVersion;
-    hash = "sha256-Lt0bIYPCXhpVRQcklbKRCo7PI39TA6Xj9puKFk4hkhw=";
+    hash = "sha256-Sk2P6lTXqy+fKyFFCrHHA1FAWRqqLQ6npXsgsohopm4=";
   };
 
   wrapperOptions = [
@@ -153,7 +153,7 @@ let
 in
 goBuild (finalAttrs: {
   pname = "ollama";
-  version = "0.40.25";
+  version = "0.40.26";
 
   __structuredAttrs = true;
 
@@ -161,10 +161,10 @@ goBuild (finalAttrs: {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oLco1kukcbqOFHXA2uEacrK2PgUupjJYtIL3f1gjLSw=";
+    hash = "sha256-U00MvCO7sHbWi5V2oaHwRmPgMTBoW35XYhaLeMNduog=";
   };
 
-  vendorHash = "sha256-UHzfIaiEKZJ2woVBxlrk6fr9jtYO5oziC3ZObU2k1aQ=";
+  vendorHash = "sha256-Le4a+EH3Uf7eUMUeeogfnrx/QxBFbMNTmVb7wcY0xWQ=";
   proxyVendor = true;
 
   env =
