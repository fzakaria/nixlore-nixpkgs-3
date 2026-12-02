From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.coacd: init at 1.0.14
Date: Wed, 02 Dec 2026 21:10:13 +0000
Message-ID: <596808.patch.6f4809b0a154@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/6f4809b0a154cceca08b1bfe87543afabfbdcedf
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211013.xgKNNb9ab5LC05ROwsK5u-Y5l1INcuQIB7DuuJWG3a8@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/coacd/default.nix          | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/coacd/default.nix

diff --git a/pkgs/development/python-modules/coacd/default.nix b/pkgs/development/python-modules/coacd/default.nix
new file mode 100644
index 000000000000..6e5a34504d18
--- /dev/null
+++ b/pkgs/development/python-modules/coacd/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  stdenv,
+  autoPatchelfHook,
+  zlib,
+  numpy,
+}:
+
+let
+  # coacd is published as an abi3 wheel for CPython >= 3.9, one per platform.
+  # See https://pypi.org/project/coacd/#files
+  sources = {
+    x86_64-linux = {
+      platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
+      hash = "sha256-bBNbcXrwllI7vr8f2NMm6JUMAkI3/pgGrUbe3YtMMfA=";
+    };
+    aarch64-linux = {
+      platform = "manylinux_2_17_aarch64.manylinux2014_aarch64";
+      hash = "sha256-EkKUH8nUnrywNoxo8xyG4ni5pvGiVdEdovFmh5fiYm4=";
+    };
+  };
+
+  source = sources.${stdenv.hostPlatform.system} or null;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "coacd";
+  version = "1.0.14";
+  format = "wheel";
+
+  # Upstream ships no wheel outside these two Linux platforms.
+  disabled = source == null;
+
+  src =
+    if source != null then
+      fetchPypi {
+        inherit (finalAttrs) pname version;
+        format = "wheel";
+        dist = "cp39";
+        python = "cp39";
+        abi = "abi3";
+        inherit (source) platform hash;
+      }
+    else
+      null;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ zlib ];
+
+  dependencies = [ numpy ];
+
+  pythonImportsCheck = [ "coacd" ];
+
+  meta = {
+    description = "Approximate convex decomposition for 3D meshes with collision-aware concavity and tree search";
+    homepage = "https://github.com/colin97/CoACD";
+    license = lib.licenses.mit;
+    mainProgram = "coacd";
+    maintainers = [ lib.maintainers.fluffy-den ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3775867d125..3619eacc761a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3401,6 +3401,8 @@ self: super: with self; {
 
   co2signal = callPackage ../development/python-modules/co2signal { };
 
+  coacd = callPackage ../development/python-modules/coacd { };
+
   coal = callPackage ../development/python-modules/coal { inherit (pkgs) coal; };
 
   coapthon3 = callPackage ../development/python-modules/coapthon3 { };
