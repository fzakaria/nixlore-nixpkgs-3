From: "/u/leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs3g: enable extras (#51514)
Date: Sat, 07 Dec 2019 12:48:13 +0000
Message-ID: <75154.patch.2841de0957ce@nixpkgs.nixlore.dev>
In-Reply-To: <75154@nixpkgs.nixlore.dev>
References: <75154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75154/commits/2841de0957ce35e82aedf2ce7e449ac0261f26f2
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* ntfs-3g: enable extras
Adds a few extra utilities, most of which are useful.

* ntfs-3g: download over https

(cherry picked from commit bb1e6c993684a1bd9b342f64e21b233ab1142781)
Backport of #51514
---
 pkgs/tools/filesystems/ntfs-3g/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
index 3660649553d5..1d402090355f 100644
--- a/pkgs/tools/filesystems/ntfs-3g/default.nix
+++ b/pkgs/tools/filesystems/ntfs-3g/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
     "--enable-posix-acls"
     "--enable-xattr-mappings"
     "--${if crypto then "enable" else "disable"}-crypto"
+    "--enable-extras"
   ];
 
   postInstall =
