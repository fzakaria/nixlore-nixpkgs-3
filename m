From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: fix static cross compilation
Date: Fri, 18 Dec 2026 21:13:08 +0000
Message-ID: <604408.patch.ad36b2bdf15f@nixpkgs.nixlore.dev>
In-Reply-To: <604408@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408/commits/ad36b2bdf15f6e6f003f604b159b286050fb72cb
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/aw/aws-lc/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 009fa155896a..a7469e9815a3 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -72,7 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
+  # External linking makes go run use the cross compiler
+  env.GOFLAGS = lib.optionalString (
+    stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform
+  ) "-ldflags=-linkmode=external";
 
   depsBuildBuild = [ go ];
   nativeBuildInputs = [
@@ -142,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
       firecracker-static = pkgsStatic.firecracker;
       static = pkgsStatic.aws-lc;
       cross = pkgsCross.aarch64-multiplatform.aws-lc;
+      cross-static = pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc;
     };
     updateScript = nix-update-script { };
   };
