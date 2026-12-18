From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] rocqPackages.wasmcert: default to 2.2.2 for Rocq 9.1 and 9.2
Date: Fri, 18 Dec 2026 10:28:00 +0000
Message-ID: <604141.patch.dd04d609f39a@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/dd04d609f39a22fc0b0f4c9fbf4b5a76f666354a
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102800.aCX4pP6bIHXq5n0omP9leBv3i-zdK4Tb-UG1PB-pZ_c@z>

Require WasmCert >= 2.2.2 for the Dune build of CertiRocq and pin 2.2.0 only for the legacy release.
---
 .../rocq-modules/CertiRocq/default.nix        | 24 +++++++++++--------
 .../rocq-modules/wasmcert/default.nix         |  5 ++--
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 803f52509ac7..90e3dd532701 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -16,26 +16,26 @@
 let
   defaultVersion =
     let
-      case = rocq: cc: out: {
+      case = rocq: cc: wc: out: {
         cases = [
           rocq
           cc
+          wc
         ];
         inherit out;
       };
     in
     lib.switch
-      [ coq.coq-version compcert.version ]
       [
-        (case "9.1" (lib.versions.range "3.17" "3.18") "unstable-2026-12-16")
+        coq.coq-version
+        compcert.version
+        wasmcert.version
+      ]
+      [
+        (case "9.1" (lib.versions.range "3.17" "3.18") (lib.versions.isGe "2.2.2") "unstable-2026-12-16")
       ]
       null;
 
-  # Match upstream's 9.1 CI until the Dune releases are available.
-  wasmcert' = wasmcert.override {
-    version = "2.2.1";
-    inherit compcert;
-  };
   metarocq' = import ../metarocq/9.1-dev.nix metarocq;
 
   meta = {
@@ -70,7 +70,7 @@ let
   core = mkPackage "CertiRocq" "Verified compiler for Rocq, optimized plugin and C runtime" {
     propagatedBuildInputs = [
       gmp
-      wasmcert'
+      wasmcert
       compcert
       ExtLib
       metarocq'.erasure
@@ -134,7 +134,11 @@ let
 in
 if version == "0.9.1+9.1" then
   callPackage ./legacy.nix {
-    inherit version compcert wasmcert;
+    inherit version compcert;
+    wasmcert = wasmcert.override {
+      version = "2.2.0";
+      inherit compcert;
+    };
   }
 else
   core
diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
index 505720ee17eb..6206bc3351cb 100644
--- a/pkgs/development/rocq-modules/wasmcert/default.nix
+++ b/pkgs/development/rocq-modules/wasmcert/default.nix
@@ -30,14 +30,15 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (lib.versions.range "9.2" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1") # wasmcert 2.2.1 also supports Rocq 9.1 but would break CertiRocq
-        (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
+        (case (lib.versions.range "9.1" "9.2") (lib.versions.range "2.4" "2.6") "2.2.2")
+        (case (lib.versions.range "8.20" "9.0") (lib.versions.range "2.4" "2.5") "2.2.0")
       ]
       null;
 
   release."2.1.0".hash = "sha256-k094mxDLLeelYP+ABm+dm6Y5YrachrbhNeZhfwLHNRo=";
   release."2.2.0".hash = "sha256-GsfNpXgCG6XGqDE+bekzwZsWIHyjDTzWRuNnjCtS/88=";
   release."2.2.1".hash = "sha256-RtJXfaX/04+BuMWjnq6PKOyNm5Ed5v/ZP71C9Q8iSVk=";
+  release."2.2.2".hash = "sha256-uK4Fbl6t3W6PJNZupJFDdRzmdLpg7gI7Y4YdxhXTTcw=";
 
   mlPlugin = true;
   useDune = true;
