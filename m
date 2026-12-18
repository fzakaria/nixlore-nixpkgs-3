From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] rocqPackages.vochecker: move the voreader plugin derivation out of CertiRocq
Date: Fri, 18 Dec 2026 10:28:06 +0000
Message-ID: <604141.patch.1c235216f252@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/1c235216f2524e4708a6d878868c229553ef3f89
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102806.nastG2EaLulbGeQKstBK2SXZ2kJ_hbpUnrWFG5rz_c4@z>

---
 .../rocq-modules/CertiRocq/default.nix        | 24 ++-----------
 .../CertiRocq/use-installed-theories.nix      |  9 +++++
 .../rocq-modules/vochecker/default.nix        | 35 +++++++++++++++++--
 3 files changed, 44 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 8316fb22a5f9..69feaf704386 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -81,7 +81,6 @@ let
         compiler
         checker
         cli
-        mkVoreaderPlugin
         ;
     };
   };
@@ -90,22 +89,14 @@ let
     propagatedBuildInputs = [ core ];
   };
 
-  # Upstream's bootstrap rules track .vo files in a joint Dune workspace.
-  # In a split build these come from the installed packages via ROCQPATH.
-  useInstalledTheories = ''
-    sed -i -E '
-      /%\{read-lines:compiler_theories\}/d
-      /^ +%\{workspace_root\}\/theories\/.*\.vo$/d
-      s@-Q %\{workspace_root\}/[^ ]+ CertiRocq[.a-zA-Z]*@@g
-    ' bootstrap/{certirocqc,certirocqchk}/{,remap/}dune bootstrap/voreader/plugin/dune
-  '';
+  useInstalledTheories = import ./use-installed-theories.nix;
 
   compiler = mkPackage "CertiRocqc" "Bootstrapped CertiRocq compiler" {
-    postPatch = useInstalledTheories;
+    postPatch = useInstalledTheories "bootstrap/certirocqc/{,remap/}dune";
     propagatedBuildInputs = [ vanilla ];
   };
   checker = mkPackage "CertiRocqchk" "Bootstrapped CertiRocq checker" {
-    postPatch = useInstalledTheories;
+    postPatch = useInstalledTheories "bootstrap/certirocqchk/{,remap/}dune";
     propagatedBuildInputs = [ vanilla ];
   };
   cli = mkPackage "CertiRocq-cli" "Command-line interface to the CertiRocq compiler and checker" {
@@ -121,15 +112,6 @@ let
       runHook postInstall
     '';
   };
-  mkVoreaderPlugin =
-    vochecker:
-    mkPackage "voreader-plugin" "Verified Rocq .vo reader compiled by CertiRocq" {
-      postPatch = useInstalledTheories;
-      propagatedBuildInputs = [
-        cli
-        vochecker
-      ];
-    };
 in
 if version == "0.9.1+9.1" then
   callPackage ./legacy.nix {
diff --git a/pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix b/pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix
new file mode 100644
index 000000000000..590520268bae
--- /dev/null
+++ b/pkgs/development/rocq-modules/CertiRocq/use-installed-theories.nix
@@ -0,0 +1,9 @@
+# Upstream's bootstrap rules track .vo files in a joint Dune workspace.
+# In a split build these come from the installed packages via ROCQPATH.
+files: ''
+  sed -i -E '
+    /%\{read-lines:compiler_theories\}/d
+    /^ +%\{workspace_root\}\/theories\/.*\.vo$/d
+    s@-Q %\{workspace_root\}/[^ ]+ CertiRocq[.a-zA-Z]*@@g
+  ' ${files}
+''
diff --git a/pkgs/development/rocq-modules/vochecker/default.nix b/pkgs/development/rocq-modules/vochecker/default.nix
index 4917790f14ea..9a04cdd4d316 100644
--- a/pkgs/development/rocq-modules/vochecker/default.nix
+++ b/pkgs/development/rocq-modules/vochecker/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
   mkCoqDerivation,
+  mkRocqDerivation,
   coq,
   metarocq-unstable,
-  CertiRocq,
+  CertiRocq-cli,
   version ? null,
 }:
 
@@ -39,8 +40,7 @@ let
           mainProgram = "voreader";
         };
       };
-      # The plugin is built from CertiRocq's bootstrap sources.
-      plugin = CertiRocq.mkVoreaderPlugin vochecker;
+      inherit plugin;
     };
 
     meta = {
@@ -53,5 +53,34 @@ let
       license = lib.licenses.mit;
     };
   };
+
+  plugin = mkRocqDerivation {
+    pname = "voreader-plugin";
+    owner = "CertiRocq";
+    repo = "certirocq";
+    opam-name = "rocq-voreader-plugin";
+
+    # The plugin lives in the CLI's bootstrap tree and must match its revision.
+    defaultVersion =
+      if CertiRocq-cli.meta.rocqFilter or false then
+        null
+      else
+        {
+          inherit (CertiRocq-cli) version;
+          fetcher = _: CertiRocq-cli.src;
+        };
+
+    useDune = true;
+    postPatch = import ../CertiRocq/use-installed-theories.nix "bootstrap/voreader/plugin/dune";
+    propagatedBuildInputs = [
+      CertiRocq-cli
+      vochecker
+    ];
+
+    meta = {
+      description = "Verified Rocq .vo reader compiled by CertiRocq";
+      inherit (vochecker.meta) maintainers license;
+    };
+  };
 in
 vochecker
