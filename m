From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] stardust-xr-non-spatial-input: remove version check for nonexistent executable
Date: Mon, 28 Dec 2026 03:21:18 +0000
Message-ID: <608326.patch.82d50a3372f7@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/82d50a3372f7f8fd9ca6e014f36543fe0373910e
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I0c39d868358a9f532f81f06eac93f1d26a6a6964
---
 pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
index 1473d6678df5..c04e222685b8 100644
--- a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
+++ b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
@@ -13,7 +13,6 @@
   libxcursor,
   libxrandr,
   libxi,
-  versionCheckHook,
   nix-update-script,
 }:
 
@@ -46,9 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxrandr
     libxi
   ];
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
 
   passthru.updateScript = nix-update-script { };
 
