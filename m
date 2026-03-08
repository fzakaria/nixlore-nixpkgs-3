From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dotnet-sdk: add withWorkloads builder
Date: Sun, 08 Mar 2026 21:25:32 +0000
Message-ID: <498033.patch.11ba7a59a015@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033/commits/11ba7a59a015efd312c6563821782e64d80f1fca
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/combine-packages.nix     |   6 +
 .../compilers/dotnet/dotnet-workload-hook.sh  |   9 +
 .../compilers/dotnet/patch-nupkgs.nix         |   6 +-
 .../compilers/dotnet/with-workloads.nix       | 230 ++++++++++++++++++
 pkgs/development/compilers/dotnet/wrapper.nix |  79 +++---
 5 files changed, 297 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/dotnet-workload-hook.sh
 create mode 100644 pkgs/development/compilers/dotnet/with-workloads.nix

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index f6070922365e..bacdbb193bf7 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -14,6 +14,9 @@ dotnetPackages:
 let
   cli = builtins.head dotnetPackages;
   mkWrapper = callPackage ./wrapper.nix { };
+  workloadRoot = lib.optionalString (lib.any (package: package ? workloadIds) dotnetPackages) ''
+    --set DOTNET_ROOT "$out/share/dotnet"
+  '';
 in
 assert lib.assertMsg ((builtins.length dotnetPackages) > 0) ''
   You must include at least one package, e.g
@@ -26,6 +29,7 @@ mkWrapper "sdk" (
     paths = dotnetPackages;
     pathsToLink = map (x: "/share/dotnet/${x}") [
       "host"
+      "library-packs"
       "metadata"
       "packs"
       "sdk"
@@ -41,6 +45,7 @@ mkWrapper "sdk" (
       cp "${cli}"/share/dotnet/dotnet "$out"/share/dotnet
       # dotnet won't run if it's renamed, so we can't wrap it in-place
       makeWrapper "$out"/share/dotnet/dotnet "$out"/share/dotnet/.dotnet-wrapper \
+        ${lib.trim workloadRoot} \
         --set-default DOTNET_HOST_PATH "$out"/share/dotnet/dotnet
       # the wrapper itself can't be in $out/bin, because things follow symlinks
       # to find DOTNET_ROOT
@@ -48,6 +53,7 @@ mkWrapper "sdk" (
       if [[ -e "${cli}"/share/dotnet/dnx ]]; then
         cp "${cli}"/share/dotnet/dnx "$out"/share/dotnet
         makeWrapper "$out"/share/dotnet/dnx "$out"/share/dotnet/.dnx-wrapper \
+          ${lib.trim workloadRoot} \
           --set-default DOTNET_HOST_PATH "$out"/share/dotnet/dotnet
         ln -s "$out"/share/dotnet/.dnx-wrapper "$out"/bin/dnx
       fi
diff --git a/pkgs/development/compilers/dotnet/dotnet-workload-hook.sh b/pkgs/development/compilers/dotnet/dotnet-workload-hook.sh
new file mode 100644
index 000000000000..4e2a425e00ec
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/dotnet-workload-hook.sh
@@ -0,0 +1,9 @@
+# shellcheck shell=bash
+# Setup hook for .NET workload packs.
+# Sets DOTNETSDK_WORKLOAD_PACK_ROOTS so the SDK can find pre-installed workload packs.
+
+addWorkloadPackRoot() {
+    local sep=${DOTNETSDK_WORKLOAD_PACK_ROOTS:+:}
+    export DOTNETSDK_WORKLOAD_PACK_ROOTS="${DOTNETSDK_WORKLOAD_PACK_ROOTS:-}${sep}@workloadPackRoot@/share/dotnet"
+}
+addWorkloadPackRoot
diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
index ca830830b495..6044f7a15269 100644
--- a/pkgs/development/compilers/dotnet/patch-nupkgs.nix
+++ b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
@@ -11,6 +11,7 @@
   patchelf,
   writeShellScriptBin,
   fetchurl,
+  preserveAndroidExecutables ? false,
 }:
 
 let
@@ -39,6 +40,9 @@ let
     )
   );
 
+  # Keep the default script unchanged: it is also used to bootstrap the SDK.
+  androidFilter = lib.optionalString preserveAndroidExecutables " && [[ $interpreter != /system/bin/linker && $interpreter != /system/bin/linker64 ]]";
+
 in
 writeShellScriptBin "patch-nupkgs" (
   ''
@@ -65,7 +69,7 @@ writeShellScriptBin "patch-nupkgs" (
         if [[ "$p" != *.nix-patched ]] \
           && isELF "$p" \
           && interpreter=$(${patchelf}/bin/patchelf --print-interpreter "$p") \
-          && [ -n "$interpreter" ]; then
+          && [ -n "$interpreter" ]${androidFilter}; then
           tmp="$p".$$.nix-patched
           # if this fails to copy then another process must have patched it
           cp --reflink=auto "$p" "$tmp" || continue
diff --git a/pkgs/development/compilers/dotnet/with-workloads.nix b/pkgs/development/compilers/dotnet/with-workloads.nix
new file mode 100644
index 000000000000..7e7668cc8f9b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/with-workloads.nix
@@ -0,0 +1,230 @@
+# Compose a .NET SDK with workload packs pre-installed.
+#
+# Usage:
+#   withWorkloads sdk ["wasm-tools"]
+#
+# Workload packs live in a separate derivation. The SDK overlay links them
+# and exports DOTNETSDK_WORKLOAD_PACK_ROOTS for the workload resolver.
+sdk: workloadIds:
+
+{
+  stdenvNoCC,
+  lib,
+  buildEnv,
+  fetchNupkg,
+  patchNupkgs,
+  callPackage,
+  systemToDotnetRid,
+  lndir,
+}:
+
+let
+  mkWrapper = callPackage ./wrapper.nix { };
+  hostRid = systemToDotnetRid stdenvNoCC.hostPlatform.system;
+
+  sdkVersion =
+    workloadData.featureBands.${sdk.version}
+      or (throw "No verified workload data for SDK ${sdk.version}; run pkgs/development/compilers/dotnet/update-workloads.sh ${majorMinor}");
+
+  majorMinor = lib.concatStringsSep "." (lib.take 2 (lib.splitVersion sdk.version));
+
+  # Load the workload data for this SDK band.
+  workloadData =
+    let
+      dataFile = ./workloads/${majorMinor}.nix;
+    in
+    assert lib.assertMsg (builtins.pathExists dataFile)
+      "No workload data for .NET ${majorMinor}. Supported: 10.0, 11.0.";
+    import dataFile;
+
+  # Resolve the list of pack keys needed for the requested workloads on this RID.
+  ridWorkloads =
+    workloadData.workloadPackNames.${hostRid} or (throw "No workload data for RID ${hostRid}");
+
+  resolvedPackKeys = lib.unique (
+    lib.concatMap (
+      wid:
+      ridWorkloads.${wid}
+        or (throw "Unknown workload '${wid}'. Available: ${builtins.concatStringsSep ", " (builtins.attrNames ridWorkloads)}")
+    ) workloadIds
+  );
+
+  # Look up each pack's fetch info from the hash table.
+  packInfos = map (key: workloadData.packHashes.${key}) resolvedPackKeys;
+
+  # Fetch each pack as a nupkg and relocate it into the SDK packs layout.
+  # fetchNupkg handles download, extraction, signature removal, and native patching.
+  mkPack =
+    {
+      pname,
+      version,
+      hash,
+      kind ? "sdk",
+    }:
+    let
+      # The Android SDK ships device-side Fast Deployment helpers alongside host tools.
+      fetchPack =
+        if stdenvNoCC.hostPlatform.isLinux && pname == "Microsoft.Android.Sdk.Linux" then
+          fetchNupkg.override {
+            patchNupkgs = patchNupkgs.override { preserveAndroidExecutables = true; };
+          }
+        else
+          fetchNupkg;
+      nupkg = fetchPack {
+        inherit pname version hash;
+        installable = kind == "library";
+      };
+    in
+    stdenvNoCC.mkDerivation {
+      pname = "dotnet-workload-pack-${lib.toLower pname}";
+      inherit version;
+
+      dontUnpack = true;
+
+      # Relocate from the NuGet cache layout to the SDK packs layout.
+      # fetchNupkg installs to share/nuget/packages/<lower-pname>/<lower-version>/
+      # but MSBuild expects share/dotnet/packs/<OriginalCase-pname>/<version>/
+      installPhase =
+        if kind == "library" then
+          ''
+            runHook preInstall
+            mkdir -p "$out/share/dotnet/library-packs"
+            cp "${nupkg}"/share/nuget/source/${lib.toLower pname}/${lib.toLower version}/*.nupkg \
+              "$out/share/dotnet/library-packs/"
+            runHook postInstall
+          ''
+        else
+          ''
+            runHook preInstall
+            local packDir="$out/share/dotnet/packs/${pname}/${version}"
+            mkdir -p "$packDir"
+            cp -r "${nupkg}"/share/nuget/packages/${lib.toLower pname}/${lib.toLower version}/* "$packDir"/
+            runHook postInstall
+          '';
+
+    };
+
+  packDerivations = map mkPack packInfos;
+
+  # Combine all packs into a single root.
+  # Used both in the buildEnv (for MSBuild's direct path lookups) and
+  # exposed as WORKLOAD_PACK_ROOTS (for the C# WorkloadResolver).
+  workloadPackRoot = buildEnv {
+    name = "dotnet-workload-packs-${majorMinor}";
+    paths = packDerivations;
+    pathsToLink = map (x: "/share/dotnet/${x}") [
+      "packs"
+      "template-packs"
+      "library-packs"
+      "tool-packs"
+    ];
+  };
+
+  # Create the workload installation metadata so `dotnet workload list` works.
+  # This goes into the SDK tree via buildEnv.
+  workloadMetadata = stdenvNoCC.mkDerivation {
+    pname = "dotnet-workload-metadata";
+    version = sdk.version;
+
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      local metaDir="$out/share/dotnet/metadata/workloads/${sdkVersion}"
+      mkdir -p "$metaDir/InstalledWorkloads"
+
+      ${lib.concatMapStringsSep "\n" (wid: ''
+        touch "$metaDir/InstalledWorkloads/${wid}"
+      '') workloadIds}
+
+      # Mark as file-based install so `dotnet workload list` doesn't warn
+      # about unverified workloads.
+      echo "FileBased" > "$metaDir/InstallType"
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+  };
+
+in
+assert lib.assertMsg (workloadIds != [ ]) "withWorkloads: must specify at least one workload ID";
+assert lib.assertMsg (
+  sdk ? unwrapped
+) "withWorkloads: expected a wrapped SDK (with .unwrapped attribute)";
+mkWrapper "sdk" (
+  (buildEnv {
+    name = "dotnet-sdk-with-workloads-${sdk.version}";
+    paths = [
+      sdk.unwrapped
+      workloadMetadata
+      workloadPackRoot
+    ];
+    pathsToLink = map (x: "/share/dotnet/${x}") [
+      "host"
+      "library-packs"
+      "metadata"
+      "packs"
+      "sdk"
+      "sdk-manifests"
+      "shared"
+      "template-packs"
+      "templates"
+      "tool-packs"
+    ];
+    ignoreCollisions = true;
+    nativeBuildInputs = [ lndir ];
+    postBuild = ''
+      # SDK directory symlinks make MSBuild resolve NetCoreRoot to the bare SDK,
+      # hiding the workload library feed. Keep files linked, but materialize directories.
+      sdkDir="$out/share/dotnet/sdk/${sdk.version}"
+      unlink "$sdkDir"
+      mkdir "$sdkDir"
+      lndir -silent "${sdk.unwrapped}/share/dotnet/sdk/${sdk.version}" "$sdkDir"
+      # Managed entry points also determine the CLI and MSBuild base directories.
+      for entryPoint in dotnet.dll MSBuild.dll; do
+        unlink "$sdkDir/$entryPoint"
+        cp "${sdk.unwrapped}/share/dotnet/sdk/${sdk.version}/$entryPoint" "$sdkDir/"
+      done
+      if [[ -e "$sdkDir/MSBuild" ]]; then
+        unlink "$sdkDir/MSBuild"
+        cp "${sdk.unwrapped}/share/dotnet/sdk/${sdk.version}/MSBuild" "$sdkDir/"
+      fi
+      mkdir -p "$out"/share/dotnet
+      cp "${sdk.unwrapped}"/share/dotnet/dotnet "$out"/share/dotnet
+      cp -R "${sdk.unwrapped}"/nix-support "$out"/ 2>/dev/null || true
+      mkdir -p "$out"/bin
+      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+
+      # Remove the userlocal sentinel — it tells the SDK to look in ~/.dotnet/
+      # for workloads instead of DOTNET_ROOT. Since we pre-install workloads
+      # into the store, we want the SDK to find them here.
+      find "$out"/share/dotnet/metadata -name userlocal -delete 2>/dev/null || true
+    '';
+
+    passthru = {
+      pname = "dotnet-sdk";
+      inherit (sdk)
+        version
+        icu
+        packages
+        targetPackages
+        ;
+      inherit (sdk.unwrapped) hasILCompiler;
+      inherit (sdk) hasCrossTargetBug;
+      runtime = sdk.runtime or null;
+      aspnetcore = sdk.aspnetcore or null;
+      inherit workloadIds workloadPackRoot;
+    };
+
+    meta = sdk.meta // {
+      description = "${
+        sdk.meta.description or "dotnet"
+      } (with workloads: ${builtins.concatStringsSep ", " workloadIds})";
+    };
+  }).overrideAttrs
+    {
+      propagatedSandboxProfile = toString (sdk.__propagatedSandboxProfile or [ ]);
+    }
+)
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 7a0e5ddeb7fb..4d2aab687a61 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -2,7 +2,7 @@
   stdenv,
   stdenvNoCC,
   lib,
-  writeText,
+  makeWrapper,
   testers,
   runCommand,
   runCommandWith,
@@ -47,13 +47,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     replaceVars ./dotnet-sdk-setup-hook.sh {
       inherit lndir xmlstarlet;
     }
+  )
+  ++ lib.optional (unwrapped.passthru ? workloadPackRoot) (
+    replaceVars ./dotnet-workload-hook.sh {
+      inherit (unwrapped.passthru) workloadPackRoot;
+    }
   );
 
   propagatedSandboxProfile = toString unwrapped.__propagatedSandboxProfile;
 
   propagatedBuildInputs = lib.optional (type == "sdk") nugetPackageHook;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optional (unwrapped.passthru ? workloadPackRoot) makeWrapper;
 
   outputs = [ "out" ] ++ lib.optional (unwrapped ? man) "man";
 
@@ -66,37 +74,44 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   # completions are SDK-only
-  postInstall = lib.optionalString (type == "sdk") (
-    # `dotnet completions script <shell>` was added in .NET 10
-    if
-      lib.versionAtLeast unwrapped.version "10"
-      && stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform
-    then
-      let
-        completions = "$out/bin/dotnet completions script";
-        # Nushell output was only fixed in .NET 11: https://github.com/dotnet/sdk/pull/54743
-        withNu = lib.versionAtLeast unwrapped.version "11";
-      in
-      ''
-        (
-          source ${./dotnet-setup-hook.sh}
+  postInstall =
+    lib.optionalString (type == "sdk") (
+      # `dotnet completions script <shell>` was added in .NET 10
+      if
+        lib.versionAtLeast unwrapped.version "10"
+        && stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform
+      then
+        let
+          completions = "$out/bin/dotnet completions script";
+          # Nushell output was only fixed in .NET 11: https://github.com/dotnet/sdk/pull/54743
+          withNu = lib.versionAtLeast unwrapped.version "11";
+        in
+        ''
+          (
+            source ${./dotnet-setup-hook.sh}
+            installShellCompletion --cmd dotnet \
+              --powershell <(${completions} pwsh) \
+              --bash <(${completions} bash) \
+              --zsh <(${completions} zsh) \
+              --fish <(${completions} fish) \
+              ${lib.optionalString withNu "--nushell <(${completions} nushell)"}
+          )
+        ''
+      else
+        ''
+          # completions snippets taken from https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete#dynamic-completion-scripts-all-versions
           installShellCompletion --cmd dotnet \
-            --powershell <(${completions} pwsh) \
-            --bash <(${completions} bash) \
-            --zsh <(${completions} zsh) \
-            --fish <(${completions} fish) \
-            ${lib.optionalString withNu "--nushell <(${completions} nushell)"}
-        )
-      ''
-    else
-      ''
-        # completions snippets taken from https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete#dynamic-completion-scripts-all-versions
-        installShellCompletion --cmd dotnet \
-          --bash ${./completions/dotnet.bash} \
-          --zsh ${./completions/dotnet.zsh} \
-          --fish ${./completions/dotnet.fish}
-      ''
-  );
+            --bash ${./completions/dotnet.bash} \
+            --zsh ${./completions/dotnet.zsh} \
+            --fish ${./completions/dotnet.fish}
+        ''
+    )
+    + lib.optionalString (unwrapped.passthru ? workloadPackRoot) ''
+      wrapProgram "$out"/bin/dotnet \
+        --set DOTNET_ROOT "${unwrapped}/share/dotnet" \
+        --set DOTNET_HOST_PATH "${unwrapped}/share/dotnet/dotnet" \
+        --prefix DOTNETSDK_WORKLOAD_PACK_ROOTS : "${unwrapped.passthru.workloadPackRoot}/share/dotnet"
+    '';
 
   doInstallCheck = true;
 
