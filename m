From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] spring-boot-cli: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:06:46 +0000
Message-ID: <605557.patch.1611ac67ee9c@nixpkgs.nixlore.dev>
In-Reply-To: <605557@nixpkgs.nixlore.dev>
References: <605557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605557/commits/1611ac67ee9c061a1612f97f3511333b585343be
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/sp/spring-boot-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sp/spring-boot-cli/package.nix b/pkgs/by-name/sp/spring-boot-cli/package.nix
index c60010d0da54..82261bcf5571 100644
--- a/pkgs/by-name/sp/spring-boot-cli/package.nix
+++ b/pkgs/by-name/sp/spring-boot-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   jdk,
   makeWrapper,
   installShellFiles,
@@ -19,11 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0QexrxlQBOq917CyFFZzt6AV/HCwxIafNAPGLnOlN/o=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
+  # Shebang of spring
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
     rm bin/spring.bat
