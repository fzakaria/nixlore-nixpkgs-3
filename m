From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] repath-studio: passthru.tests handle on all chromium platforms
Date: Wed, 16 Dec 2026 10:04:49 +0000
Message-ID: <603130.patch.e8c88294078c@nixpkgs.nixlore.dev>
In-Reply-To: <603130@nixpkgs.nixlore.dev>
References: <603130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603130/commits/e8c88294078ceb1e96b59f83a07af1be277d595a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100449.jKJ4OLhmS8HzOwiyUk2ggyj07poXlTpsoGlTHsNiEZA@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/repath-studio/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 4336d61d4dfd..dc156d308836 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -258,11 +258,13 @@ buildNpmPackage (finalAttrs: {
 
     updateScript = ./update.sh;
     inherit jediSrc parsoSrc;
-    # chromium is unavailable on Darwin, and firefox/electron cannot run in the macOS nix sandbox
-    ${if stdenv.hostPlatform.isLinux then "tests" else null} = {
+  }
+  # chromium is unavailable on Darwin, and firefox/electron cannot run in the macOS nix sandbox
+  // lib.optionalAttrs (lib.meta.availableOn stdenv.hostPlatform chromium) {
+    tests = {
       inherit (nixosTests) repath-studio;
       unit = finalAttrs.finalPackage.overrideAttrs (prev: {
-        pname = "${prev.pname}-karma-tests";
+        pname = "repath-studio-tests";
 
         nativeCheckInputs = [
           writableTmpDirAsHomeHook
