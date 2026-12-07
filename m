From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/67] rocmPackages_10.rocprofile-register: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:50 +0000
Message-ID: <598757.patch.f4a98762b06a@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/f4a98762b06a9dcf89436af217808059bdf0cd83
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130450.MMtJOUqikfRO8H_XDZSJnwWS6nYchrdkrW9791B_RvY@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  6 ++--
 .../10/rocprofiler-register/default.nix       | 30 ++-----------------
 2 files changed, 6 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 2ad5f9310c63..598fa772c72e 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -53,9 +53,9 @@ let
 
       #  rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
 
-      #  rocprofiler-register = self.callPackage ./rocprofiler-register {
-      #    inherit (llvm) clang;
-      #  };
+      rocprofiler-register = self.callPackage ./rocprofiler-register {
+        inherit (llvm) clang;
+      };
 
       #  rocm-runtime = self.callPackage ./rocm-runtime {
       #    stdenv = origStdenv;
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
index 710985790d70..5da45a91198a 100644
--- a/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
@@ -12,48 +12,24 @@
   cmake,
   clang,
   python3Packages,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler-register";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocprofiler-register"
       "shared"
     ];
-    hash = "sha256-XhxED3LHIjxBcSVyyEC3pgg0fyKyfKtHkF7umExSboM=";
+    hash = "sha256-DmWJSQYopfkgVHFopPRthyCue87CFtPEJeClckK+GoU=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprofiler-register";
 
-  patches = [
-    (fetchpatch {
-      # [rocprofiler-sdk][rocprofiler-register] add CPackComponent
-      url = "https://github.com/ROCm/rocm-systems/commit/ef7253365c420ca486f074b9e9119a222e30fea0.patch";
-      hash = "sha256-dwqvZ4AaTcOk2mSnxgHp/NbhjlD8W6KVz1H5ZF4i/Tw=";
-      relative = "projects/rocprofiler-register";
-    })
-    (fetchpatch {
-      # [rocprofiler-register] Fix compilation with system fmt/glog
-      url = "https://github.com/ROCm/rocm-systems/commit/c8ad2522083c6e00539ce5c1c22df766c20084fb.patch";
-      hash = "sha256-VloRKV6kUzIfIInltx/bV1EM0FUfeQZrVAx6qgdsLyg=";
-      relative = "projects/rocprofiler-register";
-    })
-    (fetchpatch {
-      # fix(rocprofiler-sdk): include fmt/format.h instead of fmt/core.h for fmt::format
-      # fmt 12.2.0 changes the meaning of fmt/core.h so it no longer includes
-      # fmt::format, so this upstream commit switches to the correct header.
-      url = "https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a.patch";
-      hash = "sha256-ip/s7tmUptcXMen3fyQJYKiZKwoe3SH0XqTVb0YBA7k=";
-      relative = "projects/rocprofiler-register";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     clang
