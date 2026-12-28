From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 1.5.0 -> 1.8.0
Date: Mon, 28 Dec 2026 13:10:45 +0000
Message-ID: <608473.patch.ca3c9c6e0b68@nixpkgs.nixlore.dev>
In-Reply-To: <608473@nixpkgs.nixlore.dev>
References: <608473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608473/commits/ca3c9c6e0b689073aa08dc36f6da54e85f6e38eb
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.5.0 upstream renamed the k8s plugin to cluster and added the build, builder,
container-core-clusters and cluster-hoststore plugins. The executables of build and builder have
different names from their plugins, so each plugin now lists its executable and source directory.

Upstream supports only macOS 26 and later, so raise the minimum version from 15.0.

Fixes GHSA-vgrw-36j7-r93w, GHSA-fqxg-rrf3-358v and the 1.8.0 EXT4 advisories.

Changelog: https://github.com/apple/container/releases/tag/1.8.0

Co-authored-by: Onni Hakala <onni@flaky.build>
Assisted-by: oh-my-pi (Claude Opus 5.6)
---
 doc/release-notes/rl-2705.section.md  |  2 +
 pkgs/by-name/co/container/package.nix | 62 +++++++++++++++++++++------
 2 files changed, 50 insertions(+), 14 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index ed92d191b638..98b3b4f16dad 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -42,6 +42,8 @@
   The `i7` command no longer exists upstream; use `inform7` to compile projects and `inblorb` to package releases.
   See the [upstream release notes](https://github.com/ganelson/inform/releases/tag/v10.1.2).
 
+- `container` has been updated from 1.5.0 to 1.8.0 and now requires macOS 26 or later, the oldest version upstream supports.
+
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index b9abb47b07dd..111becde2e6e 100644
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
@@ -49,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     apple-sdk_26
-    (darwinMinVersionHook "15.0")
+    (darwinMinVersionHook "26.0")
     libarchive
     zlib
     bzip2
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
