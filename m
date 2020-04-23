From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] de-materialize resolveTimeDeps
Date: Thu, 23 Apr 2020 00:09:18 +0000
Message-ID: <85827.patch.cb37f5be6808@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/cb37f5be68085bc1457c764757f2c46a4b418631
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/misc/resholve/resholve.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index cf2fada1535d..20286947d51d 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -31,7 +31,6 @@ let
       "${rSrc}/0004-disable-internal-py-yajl-for-nix-built.patch"
     ];
   };
-  resolveTimeDeps = [ file findutils gettext ];
 in
 python27Packages.buildPythonApplication {
   pname = "resholve";
@@ -55,7 +54,7 @@ python27Packages.buildPythonApplication {
   '';
   inherit doCheck;
   checkInputs = [ bats ];
-  RESHOLVE_PATH = "${stdenv.lib.makeBinPath resolveTimeDeps}";
+  RESHOLVE_PATH = "${stdenv.lib.makeBinPath [ file findutils gettext ]}";
 
   
   checkPhase = ''
