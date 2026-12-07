From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/67] rocmPackages_10.rocr-debug-agent: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:08 +0000
Message-ID: <598757.patch.57628edfd178@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/57628edfd1786008b3b157b7ce7c69b298985140
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130508.meV2YXaCWkM6JPXjR9hkDNVSpb9UL6-lhF3aCQaHiZM@z>

---
 pkgs/development/rocm-modules/10/default.nix    |  2 +-
 .../10/rocr-debug-agent/default.nix             | 17 ++++++++++++-----
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 862bfe96235d..d02868e913d1 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -106,7 +106,7 @@ let
 
       rocdbgapi = self.callPackage ./rocdbgapi { };
 
-      #rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
+      rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
 
       rocprim = self.callPackage ./rocprim { };
 
diff --git a/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix b/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix
index a153ff75e284..ec533d71f0d0 100644
--- a/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix
+++ b/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix
@@ -12,19 +12,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocr-debug-agent";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocr_debug_agent";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-w2Zg4kpuKy68DkVGsBTUsjRZoV/Y/Z3Q8s0oSIR3Ask=";
+    # rocr_debug_agent lives in the rocm-systems monorepo since ROCm 10
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocr-debug-agent"
+      "shared"
+    ];
+    hash = "sha256-XJ9NGk7Xb5syTrQ3NtUWdjQpMbJXGlcGOGDvYlGLIvA=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocr-debug-agent";
 
   nativeBuildInputs = [
     cmake
     clr
-    python3 # TODO: check for scripts that need patchShebangs in output
+    # TODO: check for scripts that need patchShebangs in output
+    python3
   ];
 
   buildInputs = [
