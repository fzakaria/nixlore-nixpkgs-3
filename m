From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages_10.clr: fix impure test namespacing
Date: Sat, 02 Jan 2027 03:49:49 +0000
Message-ID: <610421.patch.b31e82abece8@nixpkgs.nixlore.dev>
In-Reply-To: <610421@nixpkgs.nixlore.dev>
References: <610421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610421/commits/b31e82abece8d41405ae4199d814be77c2747999
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/rocm-modules/10/clr/test-hiprtc-type-traits.nix | 2 +-
 pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix        | 2 +-
 pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix          | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix b/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix
index f0f3628fcdaa..6710f8a86463 100644
--- a/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix
+++ b/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix
@@ -33,7 +33,7 @@ let
 in
 makeImpureTest {
   name = "hiprtc-type-traits";
-  testedPackage = "rocmPackages.clr";
+  testedPackage = "rocmPackages_10.clr";
 
   sandboxPaths = [
     "/sys"
diff --git a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
index 0ef9297adc88..6f6d92c640b0 100644
--- a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
+++ b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
@@ -7,7 +7,7 @@
 
 makeImpureTest {
   name = "opencl-cts";
-  testedPackage = "rocmPackages.clr";
+  testedPackage = "rocmPackages_10.clr";
 
   sandboxPaths = [
     "/sys"
diff --git a/pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix b/pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix
index e03655907c7b..b258d9db1c8d 100644
--- a/pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix
+++ b/pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix
@@ -8,7 +8,7 @@
 
 makeImpureTest {
   name = "rocm-smi";
-  testedPackage = "rocmPackages.clr";
+  testedPackage = "rocmPackages_10.clr";
   nativeBuildInputs = [
     clinfo
     rocm-smi
