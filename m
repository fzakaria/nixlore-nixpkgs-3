From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] bcachefs-tools: set SKIP_COMPLETIONS=1
Date: Sun, 13 Dec 2026 15:54:56 +0000
Message-ID: <601905.patch.619dc093db82@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/619dc093db82a9742d1845e843953266928dd851
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already install completions on our own in postInstall.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 3ed3cda9e5db..150f62f89564 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     "VERSION=${finalAttrs.version}"
     "INITRAMFS_DIR=${placeholder "out"}/etc/initramfs-tools"
     "DKMSDIR=${placeholder "dkms"}"
+    "SKIP_COMPLETIONS=1"
 
     # While adding systemdMinimal and udev to buildInputs would let the Makefile
     # set these automatically using the paths in systemd.pc and udev.pc, they
