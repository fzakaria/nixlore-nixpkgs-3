From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] rocqPackages.CertiRocq: use split Dune builds without Nix patches
Date: Fri, 18 Dec 2026 10:28:07 +0000
Message-ID: <604141.patch.0f8dd96ddc69@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/0f8dd96ddc69e8f6e67d2ff57a8166ab726376a8
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102807.i8kGCsCRCezXK6xV2FZZWEMzFr8P6c4jjMSfcamWMUs@z>

---
 .../development/rocq-modules/CertiRocq/default.nix | 14 ++++++--------
 .../CertiRocq/use-installed-theories.nix           |  9 ---------
 .../development/rocq-modules/vochecker/default.nix |  1 -
 3 files changed, 6 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 69feaf704386..8cc4fa1f1145 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -31,7 +31,7 @@ let
         wasmcert.version
       ]
       [
-        (case "9.1" (lib.versions.range "3.17" "3.18") (lib.versions.isGe "2.2.2") "unstable-2026-12-16")
+        (case "9.1" (lib.versions.range "3.17" "3.18") (lib.versions.isGe "2.2.2") "unstable-2026-12-18")
       ]
       null;
 
@@ -51,9 +51,11 @@ let
         owner = "CertiRocq";
         repo = "certirocq";
         opam-name = "rocq-${lib.toLower pname}";
-        release."unstable-2026-12-16" = {
-          rev = "77377b45d0470d6a1afd8a16cb2b7e88baf3e7f1";
-          hash = "sha256-GVjfQ8E6i3gEdbqEcEXHFueKFVkjGyQt7ZAIAbPdJWA=";
+        release."unstable-2026-12-18" = {
+          # Use the split-package fix until it lands upstream.
+          owner = "womeier";
+          rev = "1fd74160552f33f09f05815071715b356179e84f";
+          hash = "sha256-TXv1XzgLVFV1b2LBTmtFHz4QA8fVe96o/eO6KsmQu3c=";
         };
         releaseRev = v: "v${v}";
         useDune = true;
@@ -89,14 +91,10 @@ let
     propagatedBuildInputs = [ core ];
   };
 
-  useInstalledTheories = import ./use-installed-theories.nix;
-
   compiler = mkPackage "CertiRocqc" "Bootstrapped CertiRocq compiler" {
-    postPatch = useInstalledTheories "bootstrap/certirocqc/{,remap/}dune";
     propagatedBuildInputs = [ vanilla ];
   };
   checker = mkPackage "CertiRocqchk" "Bootstrapped CertiRocq checker" {
-    postPatch = useInstalledTheories "bootstrap/certirocqchk/{,remap/}dune";
     propagatedBuildInputs = [ vanilla ];
   };
   cli = mkPackage "CertiRocq-cli" "Command-line interface to the CertiRocq compiler and checker" {
diff --git a/pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix b/pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix
deleted file mode 100644
index 590520268bae..000000000000
--- a/pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-# Upstream's bootstrap rules track .vo files in a joint Dune workspace.
-# In a split build these come from the installed packages via ROCQPATH.
-files: ''
-  sed -i -E '
-    /%\{read-lines:compiler_theories\}/d
-    /^ +%\{workspace_root\}\/theories\/.*\.vo$/d
-    s@-Q %\{workspace_root\}/[^ ]+ CertiRocq[.a-zA-Z]*@@g
-  ' ${files}
-''
diff --git a/pkgs/development/rocq-modules/vochecker/default.nix b/pkgs/development/rocq-modules/vochecker/default.nix
index 9a04cdd4d316..2770bee614db 100644
--- a/pkgs/development/rocq-modules/vochecker/default.nix
+++ b/pkgs/development/rocq-modules/vochecker/default.nix
@@ -71,7 +71,6 @@ let
         };
 
     useDune = true;
-    postPatch = import ../CertiRocq/use-installed-theories.nix "bootstrap/voreader/plugin/dune";
     propagatedBuildInputs = [
       CertiRocq-cli
       vochecker
