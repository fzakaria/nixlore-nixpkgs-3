From: "leo60228" <iakornfeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntfs-3g: enable extras
Date: Tue, 04 Dec 2018 16:07:02 +0000
Message-ID: <51514.patch.42cdc112373f@nixpkgs.nixlore.dev>
In-Reply-To: <51514@nixpkgs.nixlore.dev>
References: <51514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51514/commits/42cdc112373fc07fa5195f7b5ea2f717ddd400f8
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a few extra utilities, most of which are useful.
---
 pkgs/tools/filesystems/ntfs-3g/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
index 7ee54a63fbb8..dc9e48eca541 100644
--- a/pkgs/tools/filesystems/ntfs-3g/default.nix
+++ b/pkgs/tools/filesystems/ntfs-3g/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     "--enable-posix-acls"
     "--enable-xattr-mappings"
     "--${if crypto then "enable" else "disable"}-crypto"
+    "--enable-extras"
   ];
 
   postInstall =
