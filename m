From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Fix kernel build for Linux >= 4.14.90. Fixes #53891.
Date: Sun, 13 Jan 2019 19:45:43 +0000
Message-ID: <53892.patch.bfb33279b566@nixpkgs.nixlore.dev>
In-Reply-To: <53892@nixpkgs.nixlore.dev>
References: <53892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53892/commits/bfb33279b56621556d12520e225203a0cd883bae
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to 98ac5710bd493b36635bc1f9c2924bb66605e6f5.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 81846cb9b014..88e12f06e714 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -310,7 +310,7 @@ with stdenv.lib;
     NFS_V4_SECURITY_LABEL y
   ''}
   CIFS_XATTR y
-  CIFS_POSIX y
+  CIFS_POSIX? y
   CIFS_FSCACHE y
   CIFS_STATS y
   CIFS_WEAK_PW_HASH y
