From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blas: fix build
Date: Sat, 18 Apr 2020 01:07:51 +0000
Message-ID: <85470.patch.fc5090b3158d@nixpkgs.nixlore.dev>
In-Reply-To: <85470@nixpkgs.nixlore.dev>
References: <85470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85470/commits/fc5090b3158df0f10586b5c2fbdaed4cc5f488ad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/alternatives/blas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
index 1b8783438662..b1dadf23c078 100644
--- a/pkgs/build-support/alternatives/blas/default.nix
+++ b/pkgs/build-support/alternatives/blas/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
   unpackPhase = "src=$PWD";
 
   installPhase = (''
-  mkdir -p $out/lib $dev/include $dev/include/pkgconfig
+  mkdir -p $out/lib $dev/include $dev/lib/pkgconfig
 
   libblas="${lib.getLib blasProvider}/lib/libblas${stdenv.hostPlatform.extensions.sharedLibrary}"
 
