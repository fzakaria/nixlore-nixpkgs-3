From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] bcachefs-tools: remap path prefix for rustPlatform.rustLibSrc
Date: Thu, 24 Dec 2026 09:41:01 +0000
Message-ID: <606832.patch.c5377c4ce09f@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/c5377c4ce09fe23cc76a5e585d3969dca1085027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcachefs 1.40.0 embeds the Rust standard library in the module
which adds absolute paths to its source file.

Remove references to rustPlatform.rustLibSrc's store path by remapping
the paths.

(cherry picked from commit d52287952cefc8e55ce7a87443bd2443a944f54e)
---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index 5ec781471c61..9623764abde4 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     "INSTALL_MOD_PATH=${placeholder "out"}"
     "RUST_LIB_SRC=${rustPlatform.rustLibSrc}"
+    "KRUSTFLAGS+=--remap-path-prefix=${rustPlatform.rustLibSrc}/=/rust-lib-src/"
   ];
 
   # Modules are installed compressed, so the generic strip hooks skip them.
