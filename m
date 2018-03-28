From: "Okina Matara" <okinan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcachefs-tools: Changed install flag from PREFIX to DESTDIR, deleted unneeded Makefile
Date: Wed, 28 Mar 2018 00:33:46 +0000
Message-ID: <37954.patch.c5b37ffce8a5@nixpkgs.nixlore.dev>
In-Reply-To: <37954@nixpkgs.nixlore.dev>
References: <37954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37954/commits/c5b37ffce8a5e0778edd471724f3749b415ac9aa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/filesystems/bcachefs-tools/Makefile.patch | 13 -------------
 pkgs/tools/filesystems/bcachefs-tools/default.nix   |  3 +--
 2 files changed, 1 insertion(+), 15 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/bcachefs-tools/Makefile.patch

diff --git a/pkgs/tools/filesystems/bcachefs-tools/Makefile.patch b/pkgs/tools/filesystems/bcachefs-tools/Makefile.patch
deleted file mode 100644
index 812f9954cf20..000000000000
--- a/pkgs/tools/filesystems/bcachefs-tools/Makefile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Makefile b/Makefile
-index af7a206..553ac70 100644
---- a/Makefile
-+++ b/Makefile
-@@ -47,7 +47,7 @@ ifeq ($(PREFIX),/usr)
- 	INITRAMFS_DIR=$(PREFIX)/share/initramfs-tools
- else
- 	ROOT_SBINDIR=$(PREFIX)/sbin
--	INITRAMFS_DIR=/etc/initramfs-tools
-+	INITRAMFS_DIR=$(PREFIX)/etc/initramfs-tools
- endif
- 
- .PHONY: all
diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 3684b216cd75..223240ce79f9 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -13,9 +13,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ attr libuuid libscrypt libsodium keyutils liburcu zlib libaio zstd ];
-  patches = [ ./Makefile.patch ];
 
-  installFlags = [ "PREFIX=$(out)" ];
+  installFlags = [ "DESTDIR=$(out)" ];
 
   meta = with stdenv.lib; {
     description = "Tool for managing bcachefs filesystems";
