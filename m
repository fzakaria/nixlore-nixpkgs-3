From: "Herman Fries" <baracoder@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-sdk: Fixup apphost binary
Date: Wed, 14 Aug 2019 12:30:38 +0000
Message-ID: <66618.patch.2eb644d85278@nixpkgs.nixlore.dev>
In-Reply-To: <66618@nixpkgs.nixlore.dev>
References: <66618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66618/commits/2eb644d85278dcacde7a3694949c898ddc7131ce
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/sdk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
index 6c1fa37e81a4..7b5d332e8dd9 100644
--- a/pkgs/development/compilers/dotnet/sdk/default.nix
+++ b/pkgs/development/compilers/dotnet/sdk/default.nix
@@ -29,6 +29,11 @@ in
       patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ./dotnet
       patchelf --set-rpath "${rpath}" ./dotnet
       find -type f -name "*.so" -exec patchelf --set-rpath '$ORIGIN:${rpath}' {} \;
+
+      # apphost used by `dotnet tool install`
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" sdk/*/AppHostTemplate/apphost
+      patchelf --set-rpath "${rpath}" sdk/*/AppHostTemplate/apphost
+
       echo -n "dotnet-sdk version: "
       ./dotnet --version
       runHook postBuild
