From: "Evgeny Zemtsov" <eugene.zemtsov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet.sdk: 2.2.401/2.2.6 -> 3.0.0/3.0.100
Date: Wed, 30 Oct 2019 13:49:17 +0000
Message-ID: <72300.patch.983a0fb24c92@nixpkgs.nixlore.dev>
In-Reply-To: <72300@nixpkgs.nixlore.dev>
References: <72300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72300/commits/983a0fb24c92ce658a96ccffa787f1ea7f79ab92
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
index 86687b6bc20d..07ec9e9e2f4d 100644
--- a/pkgs/development/compilers/dotnet/sdk/default.nix
+++ b/pkgs/development/compilers/dotnet/sdk/default.nix
@@ -13,7 +13,7 @@ let
 in
   stdenv.mkDerivation rec {
     version = "3.0.100";
-    netCoreVersion = "3.0.100";
+    netCoreVersion = "3.0.0";
     pname = "dotnet-sdk";
 
     src = fetchurl {
@@ -45,7 +45,7 @@ in
     '';
 
     meta = with stdenv.lib; {
-      homepage = https://dotnet.github.io/;
+      homepage = https://dotnet.microsoft.com/;
       description = ".NET Core SDK ${version} with .NET Core ${netCoreVersion}";
       platforms = [ "x86_64-linux" ];
       maintainers = with maintainers; [ kuznero ];
