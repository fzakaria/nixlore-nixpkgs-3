From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencl-headers: use meta.{pkg,cmake}ConfigModules and add test
Date: Wed, 23 Dec 2026 15:00:01 +0000
Message-ID: <606507.patch.d5e33640de5f@nixpkgs.nixlore.dev>
In-Reply-To: <606507@nixpkgs.nixlore.dev>
References: <606507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606507/commits/d5e33640de5f2acafeeb9ec4dc074656b6dbbd58
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223150001.tA2ezt3jPfw-Qlg3-Y5lOc70jg7QCq_wkcoob76PE3U@z>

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
