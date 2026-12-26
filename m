From: "udf" <tabhooked@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefi-firmware-parser: fix build
Date: Sat, 26 Dec 2026 21:50:04 +0000
Message-ID: <607788.patch.070b110cb460@nixpkgs.nixlore.dev>
In-Reply-To: <607788@nixpkgs.nixlore.dev>
References: <607788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607788/commits/070b110cb460f530e5d00f4fde6920a7c85742a7
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uefi-firmware-parser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
index dca4b12db007..69f4245d755c 100644
--- a/pkgs/by-name/ue/uefi-firmware-parser/package.nix
+++ b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
@@ -4,4 +4,5 @@
 # `uefi-firmware-parser`, so the application keeps that name.
 (python3Packages.toPythonApplication python3Packages.uefi-firmware).overrideAttrs {
   pname = "uefi-firmware-parser";
+  dontCheckPythonMetadata = true;
 }
