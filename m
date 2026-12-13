From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] bcachefs-tools: don't strip the module manually
Date: Sun, 13 Dec 2026 15:54:58 +0000
Message-ID: <601905.patch.ee8515a7da3a@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/ee8515a7da3a4d55f453ff39e8315e9620d07319
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already done by INSTALL_MOD_STRIP=1 included in
kernelModuleMakeFlags.
---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index 64d25cf39be3..9acb2b55d5b9 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -30,11 +30,6 @@ stdenv.mkDerivation {
     "KRUSTFLAGS=--remap-path-prefix=${rustPlatform.rustLibSrc}/=/rust-lib-src/"
   ];
 
-  # Modules are installed compressed, so the generic strip hooks skip them.
-  # Strip before compression, like ZFS kernel module does.
-  postBuild = ''
-    find . -name '*.ko' -print0 | xargs -0 -P$NIX_BUILD_CORES ${stdenv.cc.targetPrefix}strip --strip-debug
-  '';
 
   installPhase = ''
     runHook preInstall
