From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 1.5.0 -> 1.8.0
Date: Mon, 28 Dec 2026 13:10:45 +0000
Message-ID: <608473.patch.47ca00cd2d06@nixpkgs.nixlore.dev>
In-Reply-To: <608473@nixpkgs.nixlore.dev>
References: <608473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608473/commits/47ca00cd2d06e1a0e47ec726ea7cd5095a8f9d22
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.5.0 upstream renamed the k8s plugin to cluster and added the build, builder,
container-core-clusters and cluster-hoststore plugins. The executables of build and builder have
different names from their plugins, so each plugin now lists its executable and source directory.

Fixes GHSA-vgrw-36j7-r93w, GHSA-fqxg-rrf3-358v and the 1.8.0 EXT4 advisories.

Changelog: https://github.com/apple/container/releases/tag/1.8.0

Co-authored-by: Onni Hakala <onni@flaky.build>
Assisted-by: oh-my-pi (Claude Opus 5.6)
---
 pkgs/by-name/co/container/package.nix | 60 +++++++++++++++++++++------
 1 file changed, 47 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index b9abb47b07dd..17e5147557d5 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -20,23 +20,57 @@
 }:
 
 let
+  # Plugin directory name -> SwiftPM executable and source directory under Sources/Plugins,
+  # matching the layout of upstream's `make install`. The cluster plugin lacks cluster-shim, a static
+  # Linux binary that upstream builds in a container; only `--shared-image-store` needs it.
   plugins = {
-    container-runtime-linux = "RuntimeLinux";
-    container-network-vmnet = "NetworkVmnet";
-    container-core-images = "CoreImages";
-    machine-apiserver = "MachineAPIServer";
-    k8s = "K8s";
+    container-runtime-linux = {
+      executable = "container-runtime-linux";
+      source = "RuntimeLinux";
+    };
+    container-network-vmnet = {
+      executable = "container-network-vmnet";
+      source = "NetworkVmnet";
+    };
+    container-core-clusters = {
+      executable = "container-core-clusters";
+      source = "CoreClusters";
+    };
+    container-core-images = {
+      executable = "container-core-images";
+      source = "CoreImages";
+    };
+    machine-apiserver = {
+      executable = "machine-apiserver";
+      source = "MachineAPIServer";
+    };
+    cluster = {
+      executable = "cluster";
+      source = "Cluster";
+    };
+    cluster-hoststore = {
+      executable = "cluster-hoststore";
+      source = "ClusterHostStore";
+    };
+    build = {
+      executable = "container-build";
+      source = "ContainerBuild";
+    };
+    builder = {
+      executable = "container-builder";
+      source = "ContainerBuilder";
+    };
   };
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
@@ -59,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   swiftpmDeps = fetchSwiftPMDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-pKk4/AGmtumu/+JZmTIIqXiGw3zRGD79duIgteIVS+4=";
+    hash = "sha256-fJtEVHFpHHeQh3ZaFJ961RKVjzAv0g89j906T+aOnF0=";
   };
 
   # Sources/Plugins/MachineAPIServer/Resources/{init,create-user.sh}
@@ -81,12 +115,12 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 "$binPath/container" "$out/bin/container"
     install -Dm755 "$binPath/container-apiserver" "$out/bin/container-apiserver"
     ${lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: directory: ''
+      lib.mapAttrsToList (name: plugin: ''
         pluginDir="$out/libexec/container/plugins/${name}"
-        install -Dm755 "$binPath/${name}" "$pluginDir/bin/${name}"
-        install -Dm644 Sources/Plugins/${directory}/config.toml "$pluginDir/config.toml"
-        if [ -d Sources/Plugins/${directory}/Resources ]; then
-          cp -R Sources/Plugins/${directory}/Resources "$pluginDir/resources"
+        install -Dm755 "$binPath/${plugin.executable}" "$pluginDir/bin/${name}"
+        install -Dm644 Sources/Plugins/${plugin.source}/config.toml "$pluginDir/config.toml"
+        if [ -d Sources/Plugins/${plugin.source}/Resources ]; then
+          cp -R Sources/Plugins/${plugin.source}/Resources "$pluginDir/resources"
         fi
       '') plugins
     )}
