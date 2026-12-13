From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] bcachefs-tools: set STRIP_COMPLETIONS=1
Date: Sun, 13 Dec 2026 15:54:55 +0000
Message-ID: <601905.patch.5efe1dc9cea7@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/5efe1dc9cea7ee349650394c391a25e8728bf91e
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already install completions on our own in postInstall.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index ee6e27a2fc2d..71629f016c8c 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     "VERSION=${finalAttrs.version}"
     "INITRAMFS_DIR=${placeholder "out"}/etc/initramfs-tools"
     "DKMSDIR=${placeholder "dkms"}"
+    "SKIP_COMPLETIONS=1"
 
     # While adding systemdMinimal and udev to buildInputs would let the Makefile
     # set these automatically using the paths in systemd.pc and udev.pc, they
