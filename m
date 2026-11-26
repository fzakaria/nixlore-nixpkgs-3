From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clion,rider: 2026.2.* -> 2026.3.1
Date: Thu, 26 Nov 2026 00:11:05 +0000
Message-ID: <593357.patch.f1db4939fffe@nixpkgs.nixlore.dev>
In-Reply-To: <593357@nixpkgs.nixlore.dev>
References: <593357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593357/commits/f1db4939fffe5ea3b48d71cd28df2ebb751c6f9a
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/590447

The feature these libraries provide is only enabled on Windows, so they
can just be deleted.

Assisted-by: Pi (openai/gpt-6.2-sol)
---
 .../editors/jetbrains/default.nix             |  1 +
 .../jetbrains/hooks/dotnet-backend-hook.sh    | 20 +++++++++++
 .../jetbrains/hooks/dotnet-backend.nix        | 17 ++++++++++
 pkgs/by-name/cl/clion/package.nix             | 33 +++++++-----------
 pkgs/by-name/cl/clion/version.json            | 16 ++++-----
 pkgs/by-name/ri/rider/package.nix             | 34 +++++++------------
 pkgs/by-name/ri/rider/version.json            | 16 ++++-----
 7 files changed, 80 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/hooks/dotnet-backend-hook.sh
 create mode 100644 pkgs/applications/editors/jetbrains/hooks/dotnet-backend.nix

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index a89c0d55855c..7621b78ff738 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -33,6 +33,7 @@
 
   # Hooks
   cythonDebugSpeedupsHook = callPackage ./hooks/cython-debug-speedups.nix { };
+  dotnetBackendHook = callPackage ./hooks/dotnet-backend.nix { };
   sharedLibsHook = callPackage ./hooks/shared-libs.nix { };
 
   # Plugins
diff --git a/pkgs/applications/editors/jetbrains/hooks/dotnet-backend-hook.sh b/pkgs/applications/editors/jetbrains/hooks/dotnet-backend-hook.sh
new file mode 100644
index 000000000000..e74b57188350
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/hooks/dotnet-backend-hook.sh
@@ -0,0 +1,20 @@
+#!@shell@
+
+patchJetBrainsDotnet() {
+    local backend="${jetbrainsDotnetBackend:?}" dir
+
+    # See #590447. libmsalruntime.so depends on insecure
+    # libwebkit2gtk-4.0.so.37 and libsoup-2.4.so.1. However, it is only
+    # needed for Azure Artifacts authentication, which is only enabled on
+    # Windows, as confirmed by .NET decompilation
+    rm -f "$backend"/linux-*/libmsalruntime.so \
+        "$backend"/runtimes/linux-*/native/libmsalruntime.so
+
+    for dir in "$backend"/linux-*; do
+        [[ -d "$dir" ]] || continue
+        rm -rf "$dir/dotnet"
+        ln -s "@dotnet@" "$dir/dotnet"
+    done
+}
+
+preInstallHooks+=(patchJetBrainsDotnet)
diff --git a/pkgs/applications/editors/jetbrains/hooks/dotnet-backend.nix b/pkgs/applications/editors/jetbrains/hooks/dotnet-backend.nix
new file mode 100644
index 000000000000..2327049c00b6
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/hooks/dotnet-backend.nix
@@ -0,0 +1,17 @@
+{
+  # keep-sorted start
+  bash,
+  dotnetCorePackages,
+  lib,
+  makeSetupHook,
+  # keep-sorted end
+}:
+makeSetupHook {
+  name = "jetbrains-dotnet-backend-hook";
+  substitutions = {
+    shell = lib.getExe bash;
+    # TODO: Match the .NET version shipped by each IDE; see https://github.com/NixOS/nixpkgs/issues/489048
+    dotnet = "${dotnetCorePackages.sdk_10_0-source}/share/dotnet";
+  };
+  meta.teams = [ lib.teams.jetbrains ];
+} ./dotnet-backend-hook.sh
diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 5b89601ba3d5..6b53bff1190d 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -1,6 +1,5 @@
 {
   # keep-sorted start
-  dotnetCorePackages,
   expat,
   fetchurl,
   fsnotifier,
@@ -21,7 +20,7 @@ let
   inherit (stdenv.hostPlatform) system;
   versionInfo = lib.importJSON ./version.json;
 in
-(jetbrains.mkJetBrainsProduct {
+jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
   inherit (versionInfo) version buildNumber;
 
@@ -39,7 +38,17 @@ in
     else
       null;
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    jetbrains.dotnetBackendHook
+    jetbrains.sharedLibsHook
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    jetbrainsDotnetBackend = "plugins/clion-radler/DotFiles";
+  };
+
+  # The debugger agent runs on Android, where liblog.so is provided by the OS.
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [ "liblog.so" ];
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
@@ -71,21 +80,5 @@ in
         [ lib.sourceTypes.binaryNativeCode ]
       else
         [ lib.sourceTypes.binaryBytecode ];
-    knownVulnerabilities = [
-      # Fixed in 2026.3.0.1
-      "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
-      # Fixed in 2026.3.0.2
-      "CVE-2026-114938; see https://github.com/NixOS/nixpkgs/issues/590447"
-    ];
   };
-}).overrideAttrs
-  (attrs: {
-    postInstall =
-      (attrs.postInstall or "")
-      + lib.optionalString stdenv.hostPlatform.isLinux ''
-        for dir in $out/clion/plugins/clion-radler/DotFiles/linux-*; do
-          rm -rf $dir/dotnet
-          ln -s ${dotnetCorePackages.sdk_10_0-source}/share/dotnet $dir/dotnet
-        done
-      '';
-  })
+}
diff --git a/pkgs/by-name/cl/clion/version.json b/pkgs/by-name/cl/clion/version.json
index 6d170fa98cd0..13773fe28f2f 100644
--- a/pkgs/by-name/cl/clion/version.json
+++ b/pkgs/by-name/cl/clion/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4.1",
-  "buildNumber": "262.11879.106",
+  "version": "2026.3.1",
+  "buildNumber": "263.8311.200",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1.tar.gz",
-      "hash": "sha256-bdJNAPgwhSZWUx0LXktL3rXcEWX6DfyGjds+srfVSro="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.1.tar.gz",
+      "hash": "sha256-u4W/GQYyNy5Petn0rd1x2clSs10MLoQjHTeC87280RQ="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1-aarch64.tar.gz",
-      "hash": "sha256-5pGfzKiLdBKbQgJAYKXQfloZBjNJbpPo9xJ/+sr+uwI="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.1-aarch64.tar.gz",
+      "hash": "sha256-/z0rDlVcAARTTRy5iGnzn+j5ndSp4BApvebLP9q9b+c="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1-aarch64.dmg",
-      "hash": "sha256-0zLkUy+xL3SAGgVwfHhPV88P9ziVEWgR+m6+Wi9WghY="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.1-aarch64.dmg",
+      "hash": "sha256-ppP7NTkRw3YA3DreCZgmR7kJIhTAvjRUD9nPNX8SSag="
     }
   }
 }
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 61c922a838fb..8e95601a3461 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -1,6 +1,5 @@
 {
   # keep-sorted start
-  dotnetCorePackages,
   expat,
   fetchurl,
   fsnotifier,
@@ -24,7 +23,7 @@ let
   inherit (stdenv.hostPlatform) system;
   versionInfo = lib.importJSON ./version.json;
 in
-(jetbrains.mkJetBrainsProduct {
+jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
   inherit (versionInfo) version buildNumber;
 
@@ -42,7 +41,17 @@ in
     else
       null;
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    jetbrains.dotnetBackendHook
+    jetbrains.sharedLibsHook
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    jetbrainsDotnetBackend = "lib/ReSharperHost";
+  };
+
+  # The debugger agent runs on Android, where liblog.so is provided by the OS.
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [ "liblog.so" ];
 
   # TODO: Some of these dependencies should probably also be added on Darwin - however it seems that JetBrains bundles them all? Unclear.
   #       Somebody with a Darwin machine should investigate this.
@@ -89,22 +98,5 @@ in
         [ lib.sourceTypes.binaryNativeCode ]
       else
         [ lib.sourceTypes.binaryBytecode ];
-    knownVulnerabilities = [
-      # Fixed in 2026.3.0.1
-      "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
-      # Fixed in 2026.3.0.2
-      "CVE-2026-114938; see https://github.com/NixOS/nixpkgs/issues/590447"
-    ];
   };
-}).overrideAttrs
-  (attrs: {
-    # TODO: It is not correct to bundle the .NET in nixpkgs as-is, see https://github.com/NixOS/nixpkgs/issues/489048
-    postInstall =
-      (attrs.postInstall or "")
-      + lib.optionalString stdenv.hostPlatform.isLinux ''
-        for dir in $out/rider/lib/ReSharperHost/linux-*; do
-          rm -rf $dir/dotnet
-          ln -s ${dotnetCorePackages.sdk_10_0-source}/share/dotnet $dir/dotnet
-        done
-      '';
-  })
+}
diff --git a/pkgs/by-name/ri/rider/version.json b/pkgs/by-name/ri/rider/version.json
index 23b6b9e952b4..1ca8776690e7 100644
--- a/pkgs/by-name/ri/rider/version.json
+++ b/pkgs/by-name/ri/rider/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4",
-  "buildNumber": "262.11879.110",
+  "version": "2026.3.1",
+  "buildNumber": "263.8311.205",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4.tar.gz",
-      "hash": "sha256-blrHI4pblfkFuaFATELrTXvFVm2VB1CwB48gvXij9Zk="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.1.tar.gz",
+      "hash": "sha256-IQnLZSbpUfr9WB+UyloUCfWGI9UhYPrHezuGoZ2HMfI="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4-aarch64.tar.gz",
-      "hash": "sha256-raqtxC2/4u+o46qW5Ie6e36jOFi2vBqtisUCQgVVXs0="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.1-aarch64.tar.gz",
+      "hash": "sha256-8n2j0OOHi14i1VP57R3vZ0x7Go/jtEMzEQKs78p0l80="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4-aarch64.dmg",
-      "hash": "sha256-St/VQmkd7mlOgmNqWD2/aBYn1YK4/EGrns74gYG1Mew="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.1-aarch64.dmg",
+      "hash": "sha256-R6VdYg7SHpK5ipyr7GwREuW31QOgU4CaWPGJ3XWSg/M="
     }
   }
 }
