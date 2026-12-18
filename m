From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] rocqPackages.CertiRocq: check the legacy WasmCert version instead of overriding it
Date: Fri, 18 Dec 2026 10:28:01 +0000
Message-ID: <604141.patch.30941899861d@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/30941899861dd0c9a96dcc9aa04d211b5f7de10a
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102801.dIlcJ4byePvAGJi6U1TYaoKlWGsYqI1tzoSZ8Szn7WQ@z>

---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 6 +-----
 pkgs/development/rocq-modules/CertiRocq/legacy.nix  | 2 --
 pkgs/development/rocq-modules/wasmcert/default.nix  | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 90e3dd532701..feddf80d22b3 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -134,11 +134,7 @@ let
 in
 if version == "0.9.1+9.1" then
   callPackage ./legacy.nix {
-    inherit version compcert;
-    wasmcert = wasmcert.override {
-      version = "2.2.0";
-      inherit compcert;
-    };
+    inherit compcert wasmcert;
   }
 else
   core
diff --git a/pkgs/development/rocq-modules/CertiRocq/legacy.nix b/pkgs/development/rocq-modules/CertiRocq/legacy.nix
index 074d63de89e6..5d191f291851 100644
--- a/pkgs/development/rocq-modules/CertiRocq/legacy.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/legacy.nix
@@ -8,7 +8,6 @@
   metarocq-erasure-plugin,
   metarocq-safechecker-plugin,
   ExtLib,
-  version ? null,
 }:
 
 with lib;
@@ -19,7 +18,6 @@ mkCoqDerivation {
   opam-name = "rocq-certirocq";
   mlPlugin = true;
 
-  inherit version;
   defaultVersion =
     let
       case = coq: mr: wc: out: {
diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
index 6206bc3351cb..4ec2afb71eec 100644
--- a/pkgs/development/rocq-modules/wasmcert/default.nix
+++ b/pkgs/development/rocq-modules/wasmcert/default.nix
@@ -31,7 +31,7 @@ mkCoqDerivation {
       [ coq.coq-version mathcomp-boot.version ]
       [
         (case (lib.versions.range "9.1" "9.2") (lib.versions.range "2.4" "2.6") "2.2.2")
-        (case (lib.versions.range "8.20" "9.0") (lib.versions.range "2.4" "2.5") "2.2.0")
+        (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
       ]
       null;
 
