From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/92] repath-studio: passthru.tests handle on all chromium platforms
Date: Fri, 18 Dec 2026 20:43:21 +0000
Message-ID: <604396.patch.e3afebaae341@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/e3afebaae34183f9ae6e0e953c388fec4f45f7a1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit e8c88294078ceb1e96b59f83a07af1be277d595a)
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
