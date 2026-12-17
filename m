From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotnetCorePackages.dotnet_{8..11}.vmr.stage0.vmr: patch nupkgs before ilc
Date: Thu, 17 Dec 2026 19:59:17 +0000
Message-ID: <603906.patch.778a8246db9a@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906/commits/778a8246db9a400f1e4090bced3ac0e2df196379
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes ilc errors in aspnetcore.
---
 .../development/compilers/dotnet/patch-nupkgs.nix |  2 +-
 .../dotnet/source/patch-restored-packages.proj    |  2 +-
 pkgs/development/compilers/dotnet/source/vmr.nix  | 15 +++++++++++++--
 3 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
index 9b00a0128155..fa60a4ac6fe8 100644
--- a/pkgs/development/compilers/dotnet/patch-nupkgs.nix
+++ b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
@@ -105,7 +105,7 @@ writeShellScriptBin "patch-nupkgs" (
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     #
-      if [[ x == microsoft.dotnet.ilcompiler/* ]]; then
+      if [[ $x == microsoft.dotnet.ilcompiler/* ]]; then
         pushd "$x"
         sed -i 's: -no_code_signature_warning::g' build/Microsoft.NETCore.Native.targets
         sed -i 's:Include="-ld_classic"::g' build/Microsoft.NETCore.Native.Unix.targets
diff --git a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
index 17afb946565f..287272e3eb31 100644
--- a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
+++ b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
@@ -2,7 +2,7 @@
   <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
     <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
   </Target>
-  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
+  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen;PrepareForILLink">
     <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
   </Target>
 </Project>
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index c4a551a3ed7b..0f18f26b45f3 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -1,8 +1,8 @@
 {
   llvmPackages_20,
   lib,
+  fetchFromGitHub,
   fetchurl,
-  fetchpatch2,
   dotnetCorePackages,
   jq,
   curl,
@@ -67,6 +67,17 @@ let
 
   _icu = if isDarwin then darwin.ICU else icu;
 
+  _libunwind = libunwind.overrideAttrs (old: rec {
+    version = "1.10.0-rc2";
+
+    src = fetchFromGitHub {
+      owner = "libunwind";
+      repo = "libunwind";
+      tag = "v${version}";
+      hash = "sha256-v1gWgy3IZfWGdhyOHKvSYlBrohN2DNtUgOJNVxdxOak=";
+    };
+  });
+
   version = release;
 
   runtimeDeps =
@@ -85,7 +96,7 @@ let
       krb5
     ]
     ++ lib.optionals (lib.versionAtLeast version "10") [
-      libunwind
+      _libunwind
       rapidjson
     ]
     ++ lib.optionals (lib.versionAtLeast version "11") [
