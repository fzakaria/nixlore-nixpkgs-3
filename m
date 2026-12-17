From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnetCorePackages.dotnet_{8..11}.vmr.stage0.vmr: patch nupkgs before ilc
Date: Thu, 17 Dec 2026 19:59:16 +0000
Message-ID: <603906.patch.091fc449e831@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906/commits/091fc449e831eb557052fd9aa9d9b19f3312a419
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes ilc errors in aspnetcore.
---
 .../compilers/dotnet/source/patch-restored-packages.proj        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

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
