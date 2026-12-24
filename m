From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] famistudio: dotnet 8 -> 10
Date: Thu, 24 Dec 2026 20:38:13 +0000
Message-ID: <607032.patch.c23cd884da7d@nixpkgs.nixlore.dev>
In-Reply-To: <607032@nixpkgs.nixlore.dev>
References: <607032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607032/commits/c23cd884da7d08c53bd95a923c8a3027d96a7a2e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index faacdf081d7e..0cfafb766143 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -124,6 +124,8 @@ buildDotnetModule (finalAttrs: {
 
       # Replace copying of vendored prebuilt native libraries with copying of our native libraries
       substituteInPlace ${finalAttrs.projectFile} ${libraryReplaceArgs}
+      substituteInPlace ${finalAttrs.projectFile} \
+        --replace-fail '<TargetFramework>net8.0</' '<TargetFramework>net10.0</'
 
       # Un-hardcode target platform if set
       sed -i -e '/PlatformTarget/d' ${finalAttrs.projectFile}
@@ -135,7 +137,7 @@ buildDotnetModule (finalAttrs: {
 
   projectFile = "FamiStudio/${csprojName}.csproj";
   nugetDeps = ./deps.json;
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
   nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     wrapGAppsHook3
