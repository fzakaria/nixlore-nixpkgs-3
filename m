From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] rocqPackages.vochecker: expose the reader and plugin as subpackages
Date: Fri, 18 Dec 2026 10:28:02 +0000
Message-ID: <604141.patch.cc92b79c2a4d@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/cc92b79c2a4d6d2742db3b7aaa818f5424a2e467
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102802.-yZxrfLvb-0zfDZA6grQX3xeLRr422oR7OkifFiNA0Q@z>

---
 .../rocq-modules/CertiRocq/default.nix        | 19 +++---
 .../rocq-modules/vochecker/default.nix        | 58 +++++++++++++++++++
 .../rocq-modules/voreader/default.nix         | 37 ------------
 pkgs/top-level/coq-packages.nix               |  5 +-
 pkgs/top-level/rocq-packages.nix              |  5 +-
 5 files changed, 74 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/vochecker/default.nix
 delete mode 100644 pkgs/development/rocq-modules/voreader/default.nix

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index feddf80d22b3..426c1ab06ce3 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -8,7 +8,6 @@
   compcert,
   wasmcert,
   metarocq,
-  voreader,
   ExtLib,
   version ? null,
 }:
@@ -84,7 +83,7 @@ let
         compiler
         checker
         cli
-        voreader-plugin
+        mkVoreaderPlugin
         ;
     };
   };
@@ -124,13 +123,15 @@ let
       runHook postInstall
     '';
   };
-  voreader-plugin = mkPackage "voreader-plugin" "Verified Rocq .vo reader compiled by CertiRocq" {
-    postPatch = useInstalledTheories;
-    propagatedBuildInputs = [
-      cli
-      voreader
-    ];
-  };
+  mkVoreaderPlugin =
+    vochecker:
+    mkPackage "voreader-plugin" "Verified Rocq .vo reader compiled by CertiRocq" {
+      postPatch = useInstalledTheories;
+      propagatedBuildInputs = [
+        cli
+        vochecker
+      ];
+    };
 in
 if version == "0.9.1+9.1" then
   callPackage ./legacy.nix {
diff --git a/pkgs/development/rocq-modules/vochecker/default.nix b/pkgs/development/rocq-modules/vochecker/default.nix
new file mode 100644
index 000000000000..e9c2515ad1d6
--- /dev/null
+++ b/pkgs/development/rocq-modules/vochecker/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  mkCoqDerivation,
+  coq,
+  metarocq,
+  CertiRocq,
+  version ? null,
+}:
+
+let
+  metarocq' = import ../metarocq/9.1-dev.nix metarocq;
+  vochecker = mkCoqDerivation {
+    pname = "vochecker";
+    owner = "MetaRocq";
+    repo = "vo-checker";
+    opam-name = "rocq-metarocq-vo-checker";
+
+    inherit version;
+    defaultVersion = if coq.coq-version == "9.1" then "unstable-2026-12-12" else null;
+    release."unstable-2026-12-12" = {
+      rev = "0034793c959e53458d4acc29efb513d66e9fa9cd";
+      hash = "sha256-nGLm7orvc9xFmDr2qRUT8sJq6L3L5oPcYHvl+H5esRE=";
+    };
+
+    useDune = true;
+    propagatedBuildInputs = [ metarocq'.safechecker ];
+
+    # Dune installs both executables from the same extraction.
+    outputs = [
+      "out"
+      "voreader"
+    ];
+    postInstall = ''
+      moveToOutput bin/voreader "$voreader"
+    '';
+
+    passthru = {
+      reader = vochecker.voreader // {
+        meta = vochecker.meta // {
+          mainProgram = "voreader";
+        };
+      };
+      # The plugin is built from CertiRocq's bootstrap sources.
+      plugin = CertiRocq.mkVoreaderPlugin vochecker;
+    };
+
+    meta = {
+      description = "Verified reader, writer and checker for Rocq .vo files";
+      mainProgram = "vochk";
+      maintainers = with lib.maintainers; [
+        womeier
+        _4ever2
+      ];
+      license = lib.licenses.mit;
+    };
+  };
+in
+vochecker
diff --git a/pkgs/development/rocq-modules/voreader/default.nix b/pkgs/development/rocq-modules/voreader/default.nix
deleted file mode 100644
index f612d23745c0..000000000000
--- a/pkgs/development/rocq-modules/voreader/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  mkCoqDerivation,
-  coq,
-  metarocq,
-  version ? null,
-}:
-
-let
-  metarocq' = import ../metarocq/9.1-dev.nix metarocq;
-in
-mkCoqDerivation {
-  pname = "voreader";
-  owner = "MetaRocq";
-  repo = "vo-checker";
-  opam-name = "rocq-metarocq-vo-checker";
-
-  inherit version;
-  defaultVersion = if coq.coq-version == "9.1" then "unstable-2026-12-12" else null;
-  release."unstable-2026-12-12" = {
-    rev = "0034793c959e53458d4acc29efb513d66e9fa9cd";
-    hash = "sha256-nGLm7orvc9xFmDr2qRUT8sJq6L3L5oPcYHvl+H5esRE=";
-  };
-
-  useDune = true;
-  propagatedBuildInputs = [ metarocq'.safechecker ];
-
-  meta = {
-    description = "Verified reader, writer and checker for Rocq .vo files";
-    mainProgram = "voreader";
-    maintainers = with lib.maintainers; [
-      womeier
-      _4ever2
-    ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index fdb43cac61f5..ec1bd5c71dc6 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -256,8 +256,9 @@ let
       Velisarios = callPackage ../development/rocq-modules/Velisarios { };
       Verdi = callPackage ../development/rocq-modules/Verdi { };
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
-      voreader = callPackage ../development/rocq-modules/voreader { };
-      voreader-plugin = self.CertiRocq.voreader-plugin;
+      vochecker = callPackage ../development/rocq-modules/vochecker { };
+      voreader = self.vochecker.reader;
+      voreader-plugin = self.vochecker.plugin;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vscoq-language-server = callPackage ../development/rocq-modules/vscoq-language-server { };
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 717cdce7b0fb..c3461b5fd1f6 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -255,8 +255,9 @@ let
       Velisarios = callPackage ../development/rocq-modules/Velisarios { };
       Verdi = callPackage ../development/rocq-modules/Verdi { };
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
-      voreader = callPackage ../development/rocq-modules/voreader { };
-      voreader-plugin = self.CertiRocq.voreader-plugin;
+      vochecker = callPackage ../development/rocq-modules/vochecker { };
+      voreader = self.vochecker.reader;
+      voreader-plugin = self.vochecker.plugin;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
