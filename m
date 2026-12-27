From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefi-firmware-parser: fix pname to match dist metadata. Again.
Date: Sun, 27 Dec 2026 05:37:41 +0000
Message-ID: <607930.patch.6883c4626d01@nixpkgs.nixlore.dev>
In-Reply-To: <607930@nixpkgs.nixlore.dev>
References: <607930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607930/commits/6883c4626d019883df64e5fb5f8489f715047674
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #554072. I have no idea how this had been sufficient until
now, but now it ain't, same error as before.
---
 pkgs/by-name/ue/uefi-firmware-parser/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
index dca4b12db007..92f5a3289a52 100644
--- a/pkgs/by-name/ue/uefi-firmware-parser/package.nix
+++ b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
@@ -1,7 +1 @@
-{ python3Packages }:
-
-# The Python distribution is `uefi_firmware`, but the project and its binary are
-# `uefi-firmware-parser`, so the application keeps that name.
-(python3Packages.toPythonApplication python3Packages.uefi-firmware).overrideAttrs {
-  pname = "uefi-firmware-parser";
-}
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.uefi-firmware
