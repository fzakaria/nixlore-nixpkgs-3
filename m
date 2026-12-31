From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] stardust-xr-non-spatial-input: remove version check for nonexistent executable
Date: Thu, 31 Dec 2026 11:24:31 +0000
Message-ID: <609787.patch.82d50a3372f7@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/82d50a3372f7f8fd9ca6e014f36543fe0373910e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112431.eOKJVCd5Yn3l2xvlce_n6JjpMoqHiMhCtlZ2O5WhYNc@z>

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
 
