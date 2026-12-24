From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liborbispkg-pkgtool: dotnet 8 -> 10
Date: Thu, 24 Dec 2026 20:23:53 +0000
Message-ID: <607024.patch.ec53601083c7@nixpkgs.nixlore.dev>
In-Reply-To: <607024@nixpkgs.nixlore.dev>
References: <607024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607024/commits/ec53601083c769f3ed3c18f11f55de2421c0e7cd
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liborbispkg-pkgtool/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liborbispkg-pkgtool/package.nix b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
index d67996d5ae42..ae22f24992a2 100644
--- a/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
+++ b/pkgs/by-name/li/liborbispkg-pkgtool/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildDotnetModule,
   fetchFromGitHub,
-  dotnet-sdk_8,
+  dotnet-sdk_10,
 }:
 buildDotnetModule {
   pname = "liborbispkg-pkgtool";
@@ -15,7 +15,12 @@ buildDotnetModule {
     hash = "sha256-bCnaWooLHmUK5Say4fQINUuzTAmXr8qULmkD8bVVUjU=";
   };
 
-  dotnet-sdk = dotnet-sdk_8;
+  postPatch = ''
+    substituteInPlace Directory.Build.props \
+      --replace-fail '<TargetFramework>net8.0</' '<TargetFramework>net10.0</'
+  '';
+
+  dotnet-sdk = dotnet-sdk_10;
 
   projectFile = "PkgTool.Core/PkgTool.Core.csproj";
 
