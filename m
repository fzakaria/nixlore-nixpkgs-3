From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Add build-support/autonix
Date: Fri, 10 Oct 2014 14:10:26 +0000
Message-ID: <4459.patch.9709ee04fa0a@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459/commits/9709ee04fa0a34d5743e0227ee6c0f4afbb48bf6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../autonix/call-auto-collection.nix          | 35 ++++++++
 .../autonix/call-auto-package.nix             | 85 +++++++++++++++++++
 pkgs/build-support/autonix/default.nix        | 57 +++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 4 files changed, 180 insertions(+)
 create mode 100644 pkgs/build-support/autonix/call-auto-collection.nix
 create mode 100644 pkgs/build-support/autonix/call-auto-package.nix
 create mode 100644 pkgs/build-support/autonix/default.nix

diff --git a/pkgs/build-support/autonix/call-auto-collection.nix b/pkgs/build-support/autonix/call-auto-collection.nix
new file mode 100644
index 000000000000..bb8c7973b014
--- /dev/null
+++ b/pkgs/build-support/autonix/call-auto-collection.nix
@@ -0,0 +1,35 @@
+{ pkgs, stdenv, callAutoPackage, callPackage }:
+
+path:
+{ manifest ? null
+, manifestRules ? []
+, derivationRules ? []
+, scope ? pkgs
+}:
+
+with stdenv.lib;
+
+let manifestFile = path + /manifest.nix; in
+
+assert (manifest != null) || (builtins.pathExists manifestFile);
+
+let manifestOrig = manifest; in
+
+let
+
+  manifest =
+    if manifestOrig == null
+      then (import manifestFile {})
+    else manifest;
+
+  callSubPackage = name: pkgManifest:
+    callAutoPackage (path + ("/" + name)) {
+      manifest = pkgManifest;
+      manifestRules = map (f: f name) manifestRules;
+      derivationRules = map (f: f name) derivationRules;
+      scope = scope // self;
+    };
+
+  self = mapAttrs callSubPackage manifest;
+
+in self
diff --git a/pkgs/build-support/autonix/call-auto-package.nix b/pkgs/build-support/autonix/call-auto-package.nix
new file mode 100644
index 000000000000..89ad76618676
--- /dev/null
+++ b/pkgs/build-support/autonix/call-auto-package.nix
@@ -0,0 +1,85 @@
+{ pkgs, newScope, stdenv, fetchurl }:
+
+path:
+{ manifest ? null
+, manifestRules ? []
+, derivationRules ? []
+, scope ? pkgs
+}:
+
+with stdenv.lib;
+
+let callPackage = newScope scope; in
+
+let
+  manifestFile = path + /manifest.nix;
+  defaultsFile = path + /default.nix;
+  manifestOrig = manifest;
+  manifestRulesOrig = manifestRules;
+  derivationRulesOrig = derivationRules;
+in
+
+assert (manifest != null) || (builtins.pathExists manifestFile);
+
+let
+  traceThis = x: builtins.trace x x;
+  isBuildInput = input: !(input.native || input.propagated || input.userEnv);
+  isNativeBuildInput = input: input.native && !input.propagated;
+  isPropagatedNativeBuildInput = input: input.native && input.propagated;
+  isPropagatedBuildInput = input: !input.native && input.propagated;
+  isPropagatedUserEnvPkg = input: input.userEnv;
+in
+let
+  defaultDerivationRules = [
+    (auto: attrs:
+      let
+        resolveInputs = f:
+          let resolve = input:
+                if hasAttr input.name scope
+                  then
+                    let pkg = getAttr input.name scope;
+                    in if isDerivation pkg then [pkg.outPath] else []
+                else [];
+          in concatMap resolve (filter f auto.inputs);
+      in attrs // {
+        inherit (auto) name;
+        src = fetchurl auto.src;
+        enableParallelBuilding = true;
+        buildInputs = resolveInputs isBuildInput;
+        nativeBuildInputs = resolveInputs isNativeBuildInput;
+        propagatedBuildInputs = resolveInputs isPropagatedBuildInput;
+        propagatedNativeBuildInputs = resolveInputs isPropagatedNativeBuildInput;
+        propagatedUserEnvPkgs = resolveInputs isPropagatedUserEnvPkg;
+      }
+    )
+  ];
+in
+let
+
+  trueManifest =
+    if manifest == null
+      then (import manifestFile {})
+    else manifest;
+
+  localDefaults =
+    if (builtins.pathExists defaultsFile)
+      then (callPackage defaultsFile {})
+      else {};
+
+  manifestRules =
+    manifestRulesOrig
+    ++ (localDefaults.manifestRules or []);
+
+  derivationRules =
+    derivationRulesOrig
+    ++ (localDefaults.derivationRules or [])
+    ++ defaultDerivationRules;
+
+in let
+
+  manifest = fold (f: x: f x) manifestOrig manifestRules;
+
+in
+
+stdenv.mkDerivation
+  (fold (f: as: f as) {} (map (f: f manifest) derivationRules))
diff --git a/pkgs/build-support/autonix/default.nix b/pkgs/build-support/autonix/default.nix
new file mode 100644
index 000000000000..af2005cd815e
--- /dev/null
+++ b/pkgs/build-support/autonix/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchurl, callPackage }:
+
+with stdenv.lib;
+
+
+rec {
+  callAutoPackage = callPackage ./call-auto-package.nix {};
+  callAutoCollection = callPackage ./call-auto-collection.nix {};
+
+  propagateInputs = names: name: manifest:
+    let propagate = input:
+          if builtins.elem input.name names
+            then input // { propagate = true; }
+          else input;
+    in manifest // {
+      inputs = map propagate manifest.inputs;
+    };
+
+  nativeInputs = names: name: manifest:
+    let native = input:
+          if builtins.elem input.name names
+            then input // { native = true; }
+          else input;
+    in manifest // {
+      inputs = map native manifest.inputs;
+    };
+
+  userEnvPkgs = names: name: manifest:
+    let userEnv = input:
+          if builtins.elem input.name names
+            then input // { userEnv = true; }
+          else input;
+    in manifest // {
+      inputs = map userEnv manifest.inputs;
+    };
+
+  renameInput = old: new: mapInputNames (x: if x == old then new else x);
+
+  mapInputs = f: name: manifest: manifest // { inputs = map f manifest.inputs; };
+
+  mapInputNames = f: mapInputs (i: i // { name = f i.name; });
+
+  filterInputs = f: name: manifest:
+    manifest // { inputs = filter f manifest.inputs; };
+
+  filterInputsByName = f: filterInputs (i: f i.name);
+
+  breakRecursion = name: attrs: attrs // {
+    inputs = filter (input: input.name != name) attrs.inputs;
+  };
+
+  perPackage = attrs: name: (getAttrOr name attrs (const id)) name;
+
+  addInput = i: name: manifest: manifest // { inputs = [i] ++ manifest.inputs; };
+
+  input = n: { name = n; native = false; propagated = false; userEnv = false; };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21381e7ac953..a0dd16797289 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -253,6 +253,9 @@ let
     theAttrSet = arg;
   };
 
+  autonix = callPackage ../build-support/autonix {};
+  inherit (autonix) callAutoPackage callAutoCollection;
+
   autoreconfHook = makeSetupHook
     { substitutions = { inherit autoconf automake libtool; }; }
     ../build-support/setup-hooks/autoreconf.sh;
