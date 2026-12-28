From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] udpspeeder: enable version check
Date: Mon, 28 Dec 2026 03:21:23 +0000
Message-ID: <608326.patch.72316dd04476@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/72316dd044763ed54aa592b056a71ef7264d9ad6
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I268ffdef33ac1ca106dc9098b27a16b86a6a6964
---
 pkgs/by-name/ud/udpspeeder/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ud/udpspeeder/package.nix b/pkgs/by-name/ud/udpspeeder/package.nix
index 1d1f08631254..6ab1c43c35d4 100644
--- a/pkgs/by-name/ud/udpspeeder/package.nix
+++ b/pkgs/by-name/ud/udpspeeder/package.nix
@@ -31,10 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
   doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
 
   passthru = {
     updateScript = nix-update-script { };
