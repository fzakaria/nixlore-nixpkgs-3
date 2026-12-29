From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] rocmPackages_10.hipify: 7.2.4 -> 10.0
Date: Tue, 29 Dec 2026 20:23:01 +0000
Message-ID: <609091.patch.925ec0b4ca30@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/925ec0b4ca30eee5379f049879502c160a1df963
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/10/default.nix        | 6 +++---
 pkgs/development/rocm-modules/10/hipify/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index e4316fce3608..97dc1e63a403 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -86,9 +86,9 @@ let
 
       #aotriton = self.callPackage ./aotriton { stdenv = origStdenv; };
 
-      #hipify = self.callPackage ./hipify {
-      #  stdenv = origStdenv;
-      #};
+      hipify = self.callPackage ./hipify {
+        stdenv = origStdenv;
+      };
 
       ## hsakmt was merged into rocm-runtime
       #hsakmt = self.rocm-runtime;
diff --git a/pkgs/development/rocm-modules/10/hipify/default.nix b/pkgs/development/rocm-modules/10/hipify/default.nix
index b121f0859dce..df8df5f34f93 100644
--- a/pkgs/development/rocm-modules/10/hipify/default.nix
+++ b/pkgs/development/rocm-modules/10/hipify/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipify";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "HIPIFY";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-LC0lnYetV7RPVw92zew6za6bDH4zmnERXUM4MVaRVtc=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-E4WK3pwRYlxcXBARcAzFuchMxKNDDFL+8HtFTGwE9hc=";
   };
 
   strictDeps = true;
