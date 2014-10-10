From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] kde-frameworks-5.3: propagate dependencies correctly
Date: Fri, 10 Oct 2014 14:10:30 +0000
Message-ID: <4459.patch.3c6a5b731b8f@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459/commits/3c6a5b731b8f5b5d8aa6137d4621c873c21ca66c
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/autonix/default.nix        | 109 +++++++++++-------
 .../libraries/kde-frameworks/default.nix      |  80 +++++++------
 .../extra-cmake-modules/default.nix           |  15 +++
 .../kde-frameworks/kdoctools/default.nix      |   7 +-
 .../kde-frameworks/ki18n/default.nix          |  19 +++
 .../kde-frameworks/kjsembed/default.nix       |  11 --
 .../libraries/kde-frameworks/kpty/default.nix |  10 --
 .../kde-frameworks/kservice/default.nix       |  12 --
 .../kunitconversion/default.nix               |  10 --
 9 files changed, 148 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
 create mode 100644 pkgs/development/libraries/kde-frameworks/ki18n/default.nix
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kjsembed/default.nix
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kpty/default.nix
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kservice/default.nix
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kunitconversion/default.nix

diff --git a/pkgs/build-support/autonix/default.nix b/pkgs/build-support/autonix/default.nix
index af2005cd815e..88c6df68f333 100644
--- a/pkgs/build-support/autonix/default.nix
+++ b/pkgs/build-support/autonix/default.nix
@@ -7,51 +7,74 @@ rec {
   callAutoPackage = callPackage ./call-auto-package.nix {};
   callAutoCollection = callPackage ./call-auto-collection.nix {};
 
-  propagateInputs = names: name: manifest:
-    let propagate = input:
-          if builtins.elem input.name names
-            then input // { propagate = true; }
-          else input;
-    in manifest // {
-      inputs = map propagate manifest.inputs;
-    };
-
-  nativeInputs = names: name: manifest:
-    let native = input:
-          if builtins.elem input.name names
-            then input // { native = true; }
-          else input;
-    in manifest // {
-      inputs = map native manifest.inputs;
-    };
-
-  userEnvPkgs = names: name: manifest:
-    let userEnv = input:
-          if builtins.elem input.name names
-            then input // { userEnv = true; }
-          else input;
-    in manifest // {
-      inputs = map userEnv manifest.inputs;
-    };
-
-  renameInput = old: new: mapInputNames (x: if x == old then new else x);
-
-  mapInputs = f: name: manifest: manifest // { inputs = map f manifest.inputs; };
-
-  mapInputNames = f: mapInputs (i: i // { name = f i.name; });
-
-  filterInputs = f: name: manifest:
-    manifest // { inputs = filter f manifest.inputs; };
-
-  filterInputsByName = f: filterInputs (i: f i.name);
-
-  breakRecursion = name: attrs: attrs // {
-    inputs = filter (input: input.name != name) attrs.inputs;
+  package = rec {
+    propagateInputs = names: manifest:
+      let propagate = input:
+            if builtins.elem input.name names
+              then input // { propagate = true; }
+            else input;
+      in manifest // {
+        inputs = map propagate manifest.inputs;
+      };
+
+    nativeInputs = names: manifest:
+      let native = input:
+            if builtins.elem input.name names
+              then input // { native = true; }
+            else input;
+      in manifest // {
+        inputs = map native manifest.inputs;
+      };
+
+    userEnvPkgs = names: manifest:
+      let userEnv = input:
+            if builtins.elem input.name names
+              then input // { userEnv = true; }
+            else input;
+      in manifest // {
+        inputs = map userEnv manifest.inputs;
+      };
+
+    renameInput = old: new: mapInputNames (x: if x == old then new else x);
+
+    mapInputs = f: manifest: manifest // { inputs = map f manifest.inputs; };
+
+    mapInputNames = f: mapInputs (i: i // { name = f i.name; });
+
+    filterInputs = f: manifest:
+      manifest // { inputs = filter f manifest.inputs; };
+
+    filterInputsByName = f: filterInputs (i: f i.name);
+
+    addInput = i: addInputs [i];
+    addInputs = inputs: manifest:
+      manifest // { inputs = inputs ++ manifest.inputs; };
+
+    input = n: { name = n; native = false; propagated = false; userEnv = false; };
+
+    substInputs = attrs: mapInputs (i:
+      if hasAttr i.name attrs
+        then i // getAttr i.name attrs
+      else i);
   };
 
-  perPackage = attrs: name: (getAttrOr name attrs (const id)) name;
+  collection = {
+    inherit (package) input;
+
+    breakRecursion = name: package.filterInputsByName (n: n != name);
 
-  addInput = i: name: manifest: manifest // { inputs = [i] ++ manifest.inputs; };
+    perPackage = attrs: name: getAttrOr name attrs id;
 
-  input = n: { name = n; native = false; propagated = false; userEnv = false; };
+    propagateInputs = names: const (package.propagateInputs names);
+    nativeInputs = names: const (package.nativeInputs names);
+    userEnvPkgs = names: const (package.userEnvPkgs names);
+    renameInput = old: new: const (package.renameInput old new);
+    mapInputs = f: const (package.mapInputs f);
+    mapInputNames = f: const (package.mapInputNames f);
+    filterInputs = f: const (package.filterInputs f);
+    filterInputsByName = f: const (package.filterInputsByName f);
+    addInput = i: const (package.addInput i);
+    addInputs = inputs: const (package.addInputs inputs);
+    substInputs = attrs: const (package.substInputs attrs);
+  };
 }
diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index 82804dd26ae6..65b610ff1796 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -1,8 +1,6 @@
-{ pkgs, autonix, stdenv
-, qt53
-}:
+{ pkgs, autonix, stdenv, callAutoCollection }:
 
-with autonix;
+with autonix.collection;
 with stdenv.lib;
 
 callAutoCollection ./. {
@@ -10,42 +8,58 @@ callAutoCollection ./. {
   manifestRules = [
     breakRecursion
 
-    (renameInput "pythoninterp" "python")
+    (substInputs {
+      cmake = {
+        native = true;
+        propagated = true;
+      };
 
-    (userEnvPkgs [
-      "shared_mime_info"
-    ])
+      ecm = {
+        name = "extra-cmake-modules";
+        native = true;
+        propagated = true;
+      };
 
-    (propagateInputs [
-      "cmake"
-      "gettext"
-      "pkgconfig"
-      "shared_mime_info"
-    ])
+      kdoctools = { native = true; };
 
-    (nativeInputs [
-      "cmake"
-      "gettext"
-      "kdoctools"
-      "pkgconfig"
-      "pythoninterp"
-      "shared_mime_info"
-    ])
+      # Removing the "kf5" prefix of the input names gives an extra "k"
+      kattica = { name = "attica"; };
+      kkio = { name = "kio"; };
+      ksonnet = { name = "sonnet"; };
 
-    (mapInputNames (name: if hasPrefix "qt5" name then "qt5" else name))
-    (renameInput "ecm" "extra-cmake-modules")
-    (renameInput "openexr" "ilmbase")
-    (renameInput "sharedmimeinfo" "shared_mime_info")
+      openexr = { name = "ilmbase"; };
+
+      pkgconfig = {
+        name = "pkgconfig";
+        propagated = true;
+        native = true;
+      };
+
+      polkitqt = { name = "polkit_qt5_1"; };
 
-    (mapInputNames (name:
-      if hasPrefix "kf5" name && name != "kf5"
-        then "k" + removePrefix "kf5" name
-      else name))
+      pythoninterp = {
+        name = "python";
+        native = true;
+      };
 
-    (perPackage {
-      extra-cmake-modules = filterInputsByName (n: !(hasPrefix "kf5" n));
+      sharedmimeinfo = {
+        name = "shared_mime_info";
+        userEnv = true;
+        propagated = true;
+        native = true;
+      };
     })
+
+    (mapInputNames (name: if hasPrefix "qt5" name then "qt5" else name))
+
+    (mapInputs (i:
+      if hasPrefix "kf5" i.name && i.name != "kf5"
+        then i // { name = "k" + removePrefix "kf5" i.name; propagated = true; }
+      else i))
   ];
 
-  scope = pkgs // { qt5 = qt53; };
+  scope = with pkgs; pkgs // {
+    phonon = phonon_qt5;
+    qt5 = qt53;
+  };
 }
diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
new file mode 100644
index 000000000000..3cc7ce25312f
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
@@ -0,0 +1,15 @@
+{ autonix }:
+
+with autonix.package;
+
+{
+  manifestRules = [
+    (manifest: manifest // {
+      /* Extra inputs are incorrectly detected for extra-cmake-modules because
+       * it contains CMake code to detect all those dependencies! It actually
+       * depends on CMake only.
+       */
+      inputs = [(input "cmake")];
+    })
+  ];
+}
diff --git a/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix b/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
index d7abc8c57515..7364e22d9fec 100644
--- a/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
@@ -1,13 +1,8 @@
 { autonix, docbook_xml_dtd_45, docbook_xml_xslt }:
 
-with autonix;
+with autonix.package;
 
 {
-  manifestRules = [
-    (addInput (input "pythoninterp") "")
-    (addInput (input "gettext") "")
-  ];
-
   derivationRules = [
     (manifest: attrs: attrs // {
       setupHook = ./setup-hook.sh;
diff --git a/pkgs/development/libraries/kde-frameworks/ki18n/default.nix b/pkgs/development/libraries/kde-frameworks/ki18n/default.nix
new file mode 100644
index 000000000000..727cc9b0cb3d
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/ki18n/default.nix
@@ -0,0 +1,19 @@
+{ autonix }:
+
+with autonix.package;
+
+{
+  manifestRules = [
+    (substInputs {
+      pythoninterp = {
+        name = "python";
+        native = true;
+        propagated = true;
+      };
+      gettext = {
+        native = true;
+        propagated = true;
+      };
+    })
+  ];
+}
diff --git a/pkgs/development/libraries/kde-frameworks/kjsembed/default.nix b/pkgs/development/libraries/kde-frameworks/kjsembed/default.nix
deleted file mode 100644
index e1097ba08dce..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kjsembed/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ autonix, kdoctools }:
-
-with autonix;
-
-{
-  manifestRules = [
-    (addInput (input "gettext") "")
-    (addInput (input "kf5archive") "")
-    (addInput (input "pythoninterp") "")
-  ];
-}
diff --git a/pkgs/development/libraries/kde-frameworks/kpty/default.nix b/pkgs/development/libraries/kde-frameworks/kpty/default.nix
deleted file mode 100644
index c2412b0ea53f..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kpty/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ autonix }:
-
-with autonix;
-
-{
-  manifestRules = [
-    (addInput (input "gettext") "")
-    (addInput (input "pythoninterp") "")
-  ];
-}
diff --git a/pkgs/development/libraries/kde-frameworks/kservice/default.nix b/pkgs/development/libraries/kde-frameworks/kservice/default.nix
deleted file mode 100644
index 5c172aad29b5..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kservice/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ autonix }:
-
-with autonix;
-
-{
-  manifestRules = [
-    (addInput (input "gettext") "")
-    (addInput (input "pythoninterp") "")
-    (addInput (input "karchive") "")
-    (addInput (input "kwindowsystem") "")
-  ];
-}
diff --git a/pkgs/development/libraries/kde-frameworks/kunitconversion/default.nix b/pkgs/development/libraries/kde-frameworks/kunitconversion/default.nix
deleted file mode 100644
index c2412b0ea53f..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kunitconversion/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ autonix }:
-
-with autonix;
-
-{
-  manifestRules = [
-    (addInput (input "gettext") "")
-    (addInput (input "pythoninterp") "")
-  ];
-}
