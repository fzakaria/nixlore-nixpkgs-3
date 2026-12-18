From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-loop: 0.36.1-beta -> 0.36.2-beta
Date: Fri, 18 Dec 2026 20:32:21 +0000
Message-ID: <604388.patch.f974fefe86b8@nixpkgs.nixlore.dev>
In-Reply-To: <604388@nixpkgs.nixlore.dev>
References: <604388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604388/commits/f974fefe86b831559aec30b7dd09fb862a042dd2
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-loop/package.nix | 24 ++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index 0b2932511b39..0d8fc5540f6f 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -1,22 +1,38 @@
 {
   buildGo127Module,
+  buildPackages,
   fetchFromGitHub,
+  fetchurl,
   installShellFiles,
   lib,
 }:
 
-buildGo127Module (finalAttrs: {
+let
+  # Loop and lndclient require Go 1.27.5, newer than the packaged Go 1.27.4.
+  buildGoModule = buildGo127Module.override (
+    lib.optionalAttrs (lib.versionOlder buildPackages.go_1_27.version "1.27.5") {
+      go = buildPackages.go_1_27.overrideAttrs {
+        version = "1.27.5";
+        src = fetchurl {
+          url = "https://go.dev/dl/go1.27.5.src.tar.gz";
+          hash = "sha256-cri6xmlmaxpycG8HA7q/iTbzFhg6/UzcR5rbKlmzR3k=";
+        };
+      };
+    }
+  );
+in
+buildGoModule (finalAttrs: {
   pname = "lightning-loop";
-  version = "0.36.1-beta";
+  version = "0.36.2-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "loop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3IuwgpHgq9uHca+/Zc97tELMKoBNGqxHXPAhqSdy+5k=";
+    hash = "sha256-7MiBjOB0EZrPbRfvN2MMXWoy3NPVM+xSYBfX6dkOQjE=";
   };
 
-  vendorHash = "sha256-sS2DbSIRytwfJG8jfmYsWiySSPdlbUSkKT3AOdOVYp4=";
+  vendorHash = "sha256-T4Xa7Y74Gg6tAiqwoLUGicbNvCMUS99JfeLgdFZey1o=";
 
   subPackages = [
     "cmd/loop"
