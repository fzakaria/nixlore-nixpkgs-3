From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@andre-bubel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs3g: enable extra utilities
Date: Wed, 09 Oct 2019 10:22:54 +0000
Message-ID: <70847.patch.0bcb0015a532@nixpkgs.nixlore.dev>
In-Reply-To: <70847@nixpkgs.nixlore.dev>
References: <70847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70847/commits/0bcb0015a532fc33f83d05f18badeedbe12207ce
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ntfs-3g/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
index 3660649553d5..531e87efcff5 100644
--- a/pkgs/tools/filesystems/ntfs-3g/default.nix
+++ b/pkgs/tools/filesystems/ntfs-3g/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--disable-ldconfig"
     "--exec-prefix=\${prefix}"
+    "--enable-extras"
     "--enable-mount-helper"
     "--enable-posix-acls"
     "--enable-xattr-mappings"
