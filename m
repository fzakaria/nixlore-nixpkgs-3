From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] kernel: Allow disabling CEPH
Date: Mon, 03 Oct 2016 12:32:56 +0000
Message-ID: <19194.patch.943d89d299a1@nixpkgs.nixlore.dev>
In-Reply-To: <19194@nixpkgs.nixlore.dev>
References: <19194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19194/commits/943d89d299a1da7c6c6028efc85f2bd431f069f4
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 1475d4040dd9..34eaabff6403 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -253,10 +253,10 @@ with stdenv.lib;
   CIFS_POSIX? y
   CIFS_FSCACHE? y
   ${optionalString (versionAtLeast version "3.12") ''
-    CEPH_FSCACHE y
+    CEPH_FSCACHE? y
   ''}
   ${optionalString (versionAtLeast version "3.14") ''
-    CEPH_FS_POSIX_ACL y
+    CEPH_FS_POSIX_ACL? y
   ''}
   ${optionalString (versionAtLeast version "3.13") ''
     SQUASHFS_FILE_DIRECT y
