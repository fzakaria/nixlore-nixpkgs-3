From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/67] rocmPackages_10.openmpi: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:57 +0000
Message-ID: <598757.patch.5160047c3d08@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/5160047c3d0870e88efbdd4a97867869b4a0a9c4
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130457.WqjM4rtSByNoQMmIUltZfaQ2yyToz4dYgci2bXG5Sj8@z>

---
 pkgs/development/rocm-modules/10/default.nix | 40 ++++++++++----------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 8f69299e7762..046b8d1b7f76 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -6,7 +6,7 @@
   #boost179,
   #opencv,
   python3Packages,
-  #openmpi,
+  openmpi,
   stdenv,
   pkgs,
 }:
@@ -18,7 +18,7 @@ let
       inherit (self) llvm;
       origStdenv = stdenv;
       pyPackages = python3Packages;
-      #openmpi-orig = openmpi;
+      openmpi-orig = openmpi;
       rocmClangStdenv = llvm.rocmClangStdenv;
     in
     ## update script ##
@@ -208,24 +208,24 @@ let
 
       ## Even if config.rocmSupport is false we need rocmSupport true
       ## version of ucc/ucx in openmpi in this package set
-      #openmpi = openmpi-orig.override (
-      #  prev:
-      #  let
-      #    ucx = prev.ucx.override {
-      #      enableCuda = false;
-      #      enableRocm = true;
-      #      rocmPackages = self;
-      #    };
-      #  in
-      #  {
-      #    inherit ucx;
-      #    ucc = prev.ucc.override {
-      #      enableCuda = false;
-      #      inherit ucx;
-      #    };
-      #  }
-      #);
-      #mpi = self.openmpi;
+      openmpi = openmpi-orig.override (
+        prev:
+        let
+          ucx = prev.ucx.override {
+            enableCuda = false;
+            enableRocm = true;
+            rocmPackages = self;
+          };
+        in
+        {
+          inherit ucx;
+          ucc = prev.ucc.override {
+            enableCuda = false;
+            inherit ucx;
+          };
+        }
+      );
+      mpi = self.openmpi;
 
       meta = {
         # eval all pkgsRocm release attrs with
