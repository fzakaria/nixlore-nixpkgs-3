From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] rocqPackages.voreader: init at unstable-2026-12-12
Date: Fri, 18 Dec 2026 10:27:59 +0000
Message-ID: <604141.patch.c02698c2f417@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/c02698c2f41726817c2c6b8193dce500af531477
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102759._Hib-VRmlT0I11a5i9HDo3aqVcYbZk3mJ8LEouDbpaM@z>

---
 .../rocq-modules/CertiRocq/default.nix        | 26 ++-----------
 .../rocq-modules/metarocq/9.1-dev.nix         |  9 +++++
 .../rocq-modules/voreader/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  3 +-
 pkgs/top-level/rocq-packages.nix              |  3 +-
 5 files changed, 53 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/metarocq/9.1-dev.nix
 create mode 100644 pkgs/development/rocq-modules/voreader/default.nix

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 3a7f8387a094..803f52509ac7 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -8,6 +8,7 @@
   compcert,
   wasmcert,
   metarocq,
+  voreader,
   ExtLib,
   version ? null,
 }:
@@ -35,13 +36,7 @@ let
     version = "2.2.1";
     inherit compcert;
   };
-  metarocq' = metarocq.override {
-    # The development version selects MetaRocq's Dune build with bundled plugins.
-    version.location = {
-      rev = "0c4d8c6be4b04337bc56d721eaeb44c0a689a8ab";
-      hash = "sha256-xH2BUExPEdfZqG5spVz40jvtNUuqzOTw6DZRuIoPXbc=";
-    };
-  };
+  metarocq' = import ../metarocq/9.1-dev.nix metarocq;
 
   meta = {
     maintainers = with lib.maintainers; [
@@ -51,21 +46,6 @@ let
     license = lib.licenses.mit;
   };
 
-  vo-checker = mkCoqDerivation {
-    pname = "metarocq-vo-checker";
-    owner = "MetaRocq";
-    repo = "vo-checker";
-    opam-name = "rocq-metarocq-vo-checker";
-    defaultVersion = "unstable-2026-12-12";
-    release."unstable-2026-12-12" = {
-      rev = "0034793c959e53458d4acc29efb513d66e9fa9cd";
-      hash = "sha256-nGLm7orvc9xFmDr2qRUT8sJq6L3L5oPcYHvl+H5esRE=";
-    };
-    useDune = true;
-    propagatedBuildInputs = [ metarocq'.safechecker ];
-    inherit meta;
-  };
-
   mkPackage =
     pname: description: args:
     mkCoqDerivation (
@@ -148,7 +128,7 @@ let
     postPatch = useInstalledTheories;
     propagatedBuildInputs = [
       cli
-      vo-checker
+      voreader
     ];
   };
 in
diff --git a/pkgs/development/rocq-modules/metarocq/9.1-dev.nix b/pkgs/development/rocq-modules/metarocq/9.1-dev.nix
new file mode 100644
index 000000000000..808c86410924
--- /dev/null
+++ b/pkgs/development/rocq-modules/metarocq/9.1-dev.nix
@@ -0,0 +1,9 @@
+# CertiRocq and the .vo reader need the same unreleased MetaRocq theories.
+metarocq:
+metarocq.override {
+  # The development version selects MetaRocq's Dune build with bundled plugins.
+  version.location = {
+    rev = "0c4d8c6be4b04337bc56d721eaeb44c0a689a8ab";
+    hash = "sha256-xH2BUExPEdfZqG5spVz40jvtNUuqzOTw6DZRuIoPXbc=";
+  };
+}
diff --git a/pkgs/development/rocq-modules/voreader/default.nix b/pkgs/development/rocq-modules/voreader/default.nix
new file mode 100644
index 000000000000..f612d23745c0
--- /dev/null
+++ b/pkgs/development/rocq-modules/voreader/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  mkCoqDerivation,
+  coq,
+  metarocq,
+  version ? null,
+}:
+
+let
+  metarocq' = import ../metarocq/9.1-dev.nix metarocq;
+in
+mkCoqDerivation {
+  pname = "voreader";
+  owner = "MetaRocq";
+  repo = "vo-checker";
+  opam-name = "rocq-metarocq-vo-checker";
+
+  inherit version;
+  defaultVersion = if coq.coq-version == "9.1" then "unstable-2026-12-12" else null;
+  release."unstable-2026-12-12" = {
+    rev = "0034793c959e53458d4acc29efb513d66e9fa9cd";
+    hash = "sha256-nGLm7orvc9xFmDr2qRUT8sJq6L3L5oPcYHvl+H5esRE=";
+  };
+
+  useDune = true;
+  propagatedBuildInputs = [ metarocq'.safechecker ];
+
+  meta = {
+    description = "Verified reader, writer and checker for Rocq .vo files";
+    mainProgram = "voreader";
+    maintainers = with lib.maintainers; [
+      womeier
+      _4ever2
+    ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index cac61e980dae..fdb43cac61f5 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -85,7 +85,6 @@ let
       CertiRocqc = self.CertiRocq.compiler;
       CertiRocqchk = self.CertiRocq.checker;
       CertiRocq-cli = self.CertiRocq.cli;
-      voreader-plugin = self.CertiRocq.voreader-plugin;
       Cheerios = callPackage ../development/rocq-modules/Cheerios { };
       coinduction = callPackage ../development/rocq-modules/coinduction { };
       CoLoR = callPackage ../development/rocq-modules/CoLoR (
@@ -257,6 +256,8 @@ let
       Velisarios = callPackage ../development/rocq-modules/Velisarios { };
       Verdi = callPackage ../development/rocq-modules/Verdi { };
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
+      voreader = callPackage ../development/rocq-modules/voreader { };
+      voreader-plugin = self.CertiRocq.voreader-plugin;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vscoq-language-server = callPackage ../development/rocq-modules/vscoq-language-server { };
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index f84c5b14fa17..717cdce7b0fb 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -83,7 +83,6 @@ let
       CertiRocqc = self.CertiRocq.compiler;
       CertiRocqchk = self.CertiRocq.checker;
       CertiRocq-cli = self.CertiRocq.cli;
-      voreader-plugin = self.CertiRocq.voreader-plugin;
       Cheerios = callPackage ../development/rocq-modules/Cheerios { };
       coinduction = callPackage ../development/rocq-modules/coinduction { };
       CoLoR = callPackage ../development/rocq-modules/CoLoR { };
@@ -256,6 +255,8 @@ let
       Velisarios = callPackage ../development/rocq-modules/Velisarios { };
       Verdi = callPackage ../development/rocq-modules/Verdi { };
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
+      voreader = callPackage ../development/rocq-modules/voreader { };
+      voreader-plugin = self.CertiRocq.voreader-plugin;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
