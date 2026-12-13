From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] bcachefs-tools: don't set installFlags
Date: Sun, 13 Dec 2026 15:54:54 +0000
Message-ID: <601905.patch.038a06425fa9@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/038a06425fa9e09ab4dcb8808235b954f967321b
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install Makefile rule already implies install_dkms.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 16cadbe66805..ee6e27a2fc2d 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -80,11 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  installFlags = [
-    "install"
-    "install_dkms"
-  ];
-
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
     SYSTEMD_ASK_PASSWORD = lib.getExe' systemdMinimal "systemd-ask-password";
