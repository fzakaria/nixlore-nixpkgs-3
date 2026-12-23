From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencl-headers: add cmakeConfigModules and test
Date: Wed, 23 Dec 2026 15:00:01 +0000
Message-ID: <606507.patch.f30453379c50@nixpkgs.nixlore.dev>
In-Reply-To: <606507@nixpkgs.nixlore.dev>
References: <606507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606507/commits/f30453379c50de4cf25a8b6edab122885040e83d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-headers/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencl-headers/package.nix b/pkgs/by-name/op/opencl-headers/package.nix
index 52082350a991..4b644b496b2e 100644
--- a/pkgs/by-name/op/opencl-headers/package.nix
+++ b/pkgs/by-name/op/opencl-headers/package.nix
@@ -32,7 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "OpenCL-Headers" ];
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
     };
   };
 
@@ -42,5 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = [ lib.maintainers.xokdvium ];
+    pkgConfigModules = [ "OpenCL-Headers" ];
+    cmakeConfigModules = [ "OpenCLHeaders" ];
   };
 })
