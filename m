From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inklecate: dotnet 8 -> 10
Date: Thu, 24 Dec 2026 20:22:25 +0000
Message-ID: <607022.patch.3d41df1cc9f8@nixpkgs.nixlore.dev>
In-Reply-To: <607022@nixpkgs.nixlore.dev>
References: <607022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607022/commits/3d41df1cc9f84c643796d695ac7f6d8381833229
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inklecate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inklecate/package.nix b/pkgs/by-name/in/inklecate/package.nix
index 0cee32055a36..4c2d5baa5bc3 100644
--- a/pkgs/by-name/in/inklecate/package.nix
+++ b/pkgs/by-name/in/inklecate/package.nix
@@ -17,8 +17,8 @@ buildDotnetModule rec {
   };
 
   postPatch = ''
-    find . -name "*.csproj" -exec sed -i 's/net6.0/net8.0/g' {} +
-    find . -name "*.csproj" -exec sed -i 's/netstandard2.0/net8.0/g' {} +
+    find . -name "*.csproj" -exec sed -i 's/net6.0/net10.0/g' {} +
+    find . -name "*.csproj" -exec sed -i 's/netstandard2.0/net10.0/g' {} +
     find . -name "*.csproj" -exec sed -i 's/netstandard1.0;//g' {} +
   '';
 
@@ -26,7 +26,7 @@ buildDotnetModule rec {
   nugetDeps = ./deps.json;
   executables = [ "inklecate" ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
   meta = {
     description = "Compiler for ink, inkle's scripting language";
