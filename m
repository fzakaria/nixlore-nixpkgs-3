From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/67] rocmPackages_10.mivisionx: init at 3.6.0
Date: Mon, 07 Dec 2026 13:05:42 +0000
Message-ID: <598757.patch.3e142a4a5a59@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/3e142a4a5a59f0d3a13ad187b2ccf4a85b632b54
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130542.sdf1MrlRkukJUEozmR20kEY78jllUeJCzO52BbkizBM@z>

Note: mivisionx did not get included in therock 10.0 work. At time of
commit there is coordination to get the vision libraries integrated in
therock.
See: https://github.com/ROCm/TheRock/pull/8079
---
 pkgs/development/rocm-modules/10/default.nix  | 36 ++++++++++---------
 .../rocm-modules/10/mivisionx/default.nix     |  9 ++---
 2 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 1bee0f7ca395..c82e502b37fd 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -4,7 +4,7 @@
   callPackage,
   newScope,
   boost179,
-  #opencv,
+  opencv,
   python3Packages,
   openmpi,
   stdenv,
@@ -202,22 +202,24 @@ let
 
       rpp-cpu = self.rpp.override { useCPU = true; };
 
-      #mivisionx = self.callPackage ./mivisionx {
-      #  stdenv = origStdenv;
-      #  opencv = opencv.override { enablePython = true; };
-      #};
-
-      #mivisionx-hip = self.mivisionx.override {
-      #  rpp = self.rpp-hip;
-      #  useOpenCL = false;
-      #  useCPU = false;
-      #};
-
-      #mivisionx-cpu = self.mivisionx.override {
-      #  rpp = self.rpp-cpu;
-      #  useOpenCL = false;
-      #  useCPU = true;
-      #};
+      # No therock release available as of 10.0
+      # see: https://github.com/ROCm/TheRock/pull/8079
+      mivisionx = self.callPackage ./mivisionx {
+        stdenv = origStdenv;
+        opencv = opencv.override { enablePython = true; };
+      };
+
+      mivisionx-hip = self.mivisionx.override {
+        rpp = self.rpp-hip;
+        useOpenCL = false;
+        useCPU = false;
+      };
+
+      mivisionx-cpu = self.mivisionx.override {
+        rpp = self.rpp-cpu;
+        useOpenCL = false;
+        useCPU = true;
+      };
 
       ## Even if config.rocmSupport is false we need rocmSupport true
       ## version of ucc/ucx in openmpi in this package set
diff --git a/pkgs/development/rocm-modules/10/mivisionx/default.nix b/pkgs/development/rocm-modules/10/mivisionx/default.nix
index a7eb4e647e44..cbadcf16e3cb 100644
--- a/pkgs/development/rocm-modules/10/mivisionx/default.nix
+++ b/pkgs/development/rocm-modules/10/mivisionx/default.nix
@@ -38,15 +38,16 @@ stdenv.mkDerivation (finalAttrs: {
         "opencl"
       else
         "cpu"
-    );
+    )
+    + "${clr.gpuArchSuffix}";
 
-  version = "7.2.4";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "MIVisionX";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-LyiPcZi4vU0R+eI/AbYk8ioewuqET5lCtArtPltJ+Gw=";
+    tag = "mivisionx-${finalAttrs.version}";
+    hash = "sha256-Y4rMvM2aQV8beeb1W7XxRUfuStYKCbhtLiEwwra5yV8=";
   };
 
   patches = [
