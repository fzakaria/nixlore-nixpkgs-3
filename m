From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 1.5.0 -> 1.8.0
Date: Mon, 28 Dec 2026 22:28:49 +0000
Message-ID: <608693.patch.9927879de14b@nixpkgs.nixlore.dev>
In-Reply-To: <608693@nixpkgs.nixlore.dev>
References: <608693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608693/commits/9927879de14b4f18dc4c7123590038db43af12c8
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Minimum macOS version supported is now macOS 26.

- Update list of plugins.

  New "build" and "builder" plugins are annoyingly named
  "container-build" and "container-builder" in build directory.

  "cluster" plugin has a `cluster-shim` binary in official release, but
  it cannot be built as it requires to have the container service
  running, because it is built in a container [0].

[0]: https://github.com/apple/container/blob/1.8.0/BUILDING.md#building-cluster-shim
---
 pkgs/by-name/co/container/package.nix | 28 +++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index b9abb47b07dd..cb8177e89e4f 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -21,22 +21,38 @@
 
 let
   plugins = {
+    build = "ContainerBuild";
+    builder = "ContainerBuilder";
+    cluster = "Cluster";
+    cluster-hoststore = "ClusterHostStore";
     container-runtime-linux = "RuntimeLinux";
     container-network-vmnet = "NetworkVmnet";
+    container-core-clusters = "CoreClusters";
     container-core-images = "CoreImages";
     machine-apiserver = "MachineAPIServer";
-    k8s = "K8s";
   };
+
+  pluginBin =
+    name:
+    if
+      lib.elem name [
+        "build"
+        "builder"
+      ]
+    then
+      "container-${name}"
+    else
+      name;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "1.5.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "container";
     tag = finalAttrs.version;
-    hash = "sha256-RJBtzWD/jTobi5VmwivInxpRFDAQ7MrHW2e3CNUxE1k=";
+    hash = "sha256-058N0Wbp2nYaRo8Ba14+6O0ncgjoehrSuXaxsbbqJw0=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     apple-sdk_26
-    (darwinMinVersionHook "15.0")
+    (darwinMinVersionHook "26.0")
     libarchive
     zlib
     bzip2
@@ -59,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   swiftpmDeps = fetchSwiftPMDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-pKk4/AGmtumu/+JZmTIIqXiGw3zRGD79duIgteIVS+4=";
+    hash = "sha256-fJtEVHFpHHeQh3ZaFJ961RKVjzAv0g89j906T+aOnF0=";
   };
 
   # Sources/Plugins/MachineAPIServer/Resources/{init,create-user.sh}
@@ -83,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     ${lib.concatStringsSep "\n" (
       lib.mapAttrsToList (name: directory: ''
         pluginDir="$out/libexec/container/plugins/${name}"
-        install -Dm755 "$binPath/${name}" "$pluginDir/bin/${name}"
+        install -Dm755 "$binPath/${pluginBin name}" "$pluginDir/bin/${name}"
         install -Dm644 Sources/Plugins/${directory}/config.toml "$pluginDir/config.toml"
         if [ -d Sources/Plugins/${directory}/Resources ]; then
           cp -R Sources/Plugins/${directory}/Resources "$pluginDir/resources"
