From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotnetCorePackages.dotnet_{8..11}.vmr.stage0.vmr: patch nupkgs before ilc
Date: Thu, 17 Dec 2026 19:59:17 +0000
Message-ID: <603906.patch.676847251f0a@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906/commits/676847251f0ac0a7af928565d6e2b73c7b69f09f
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes ilc errors in aspnetcore.
---
 pkgs/development/compilers/dotnet/patch-nupkgs.nix              | 2 +-
 .../compilers/dotnet/source/patch-restored-packages.proj        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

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
index 17afb946565f..66892926be51 100644
--- a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
+++ b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
@@ -2,7 +2,7 @@
   <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
     <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
   </Target>
-  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
+  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen;WriteIlcRspFileForCompilation">
     <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
   </Target>
 </Project>
