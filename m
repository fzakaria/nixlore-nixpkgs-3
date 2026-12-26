From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] keychron-udev-rules: run udevCheckHook
Date: Sat, 26 Dec 2026 14:40:01 +0000
Message-ID: <607658.patch.fde375dcf3da@nixpkgs.nixlore.dev>
In-Reply-To: <607658@nixpkgs.nixlore.dev>
References: <607658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607658/commits/fde375dcf3daabee03e3255edace30b4827dc5d5
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook runs during installCheckPhase, which is disabled by default.
---
 pkgs/by-name/ke/keychron-udev-rules/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/keychron-udev-rules/package.nix b/pkgs/by-name/ke/keychron-udev-rules/package.nix
index d22d47f00f47..350da9d7725a 100644
--- a/pkgs/by-name/ke/keychron-udev-rules/package.nix
+++ b/pkgs/by-name/ke/keychron-udev-rules/package.nix
@@ -38,6 +38,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+
   meta = {
     description = "Keychron Keyboard Udev Rules, fixes issues with keyboard detection on Linux & permissions on Keychron Launcher";
     license = lib.licenses.mit;
