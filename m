From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] xdcc-cli: enable version check
Date: Mon, 28 Dec 2026 03:21:25 +0000
Message-ID: <608326.patch.31a4bf8aff36@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/31a4bf8aff362564c26c637b18e96932aa2ef599
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: If71affb306696797d74264adb68049306a6a6964
---
 pkgs/by-name/xd/xdcc-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
index 4997f9f44467..14e7ebd0ad6d 100644
--- a/pkgs/by-name/xd/xdcc-cli/package.nix
+++ b/pkgs/by-name/xd/xdcc-cli/package.nix
@@ -19,6 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-qAQkKGyLEUR4Pf5KVjqBsdyFxsgD/docRWKrQsf7KVo=";
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
