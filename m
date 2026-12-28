From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] netbird: enable version check
Date: Mon, 28 Dec 2026 03:21:13 +0000
Message-ID: <608326.patch.0d20de7c6cef@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/0d20de7c6cefaaf8c4581b74c3c621d1b6d92054
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I239bf161fc76991b7355694bf1d02e306a6a6964
---
 pkgs/by-name/ne/netbird/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 95d15f0bab33..970a449ee970 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -189,9 +189,8 @@ buildGoModule (finalAttrs: {
         --replace-fail "/usr/bin/netbird-ui" "${component.binaryName}"
     '';
 
-  nativeInstallCheckInputs = lib.lists.optionals (component ? versionCheckProgramArg) [
-    versionCheckHook
-  ];
+  doInstallCheck = component ? versionCheckProgramArg;
+  nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/${component.binaryName}";
   versionCheckProgramArg = component.versionCheckProgramArg or "version";
 
