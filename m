From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] glxinfo: Drop dependency on mesa-noglu.dev and glu.dev
Date: Fri, 07 Oct 2016 10:10:34 +0000
Message-ID: <19321.patch.29e57d8d3f7d@nixpkgs.nixlore.dev>
In-Reply-To: <19321@nixpkgs.nixlore.dev>
References: <19321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19321/commits/29e57d8d3f7da7432e4002e196d54a25bed3b741
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9354e0e5189101da0419e3df94c1508c3cfdc33e)
---
 pkgs/tools/graphics/glxinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/glxinfo/default.nix b/pkgs/tools/graphics/glxinfo/default.nix
index a99e42891b63..03be1e909307 100644
--- a/pkgs/tools/graphics/glxinfo/default.nix
+++ b/pkgs/tools/graphics/glxinfo/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, xlibsWrapper, mesa}:
+{ stdenv, fetchurl, xlibsWrapper, mesa_noglu }:
 
 let version = "8.3.0"; in
 
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
     sha256 = "1vqb7s5m3fcg2csbiz45mha1pys2xx6rhw94fcyvapqdpm5iawy1";
   };
 
-  buildInputs = [xlibsWrapper mesa];
+  buildInputs = [ xlibsWrapper mesa_noglu ];
 
   configurePhase = "true";
 
