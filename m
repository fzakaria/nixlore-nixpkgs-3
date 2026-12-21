From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] bcachefs-tools: set SKIP_COMPLETIONS=1
Date: Mon, 21 Dec 2026 10:48:58 +0000
Message-ID: <605431.patch.3ef92b37fc2a@nixpkgs.nixlore.dev>
In-Reply-To: <605431@nixpkgs.nixlore.dev>
References: <605431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605431/commits/3ef92b37fc2a44c4b275de399bfbe6080083a490
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already install completions on our own in postInstall.

(cherry picked from commit 619dc093db82a9742d1845e843953266928dd851)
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
