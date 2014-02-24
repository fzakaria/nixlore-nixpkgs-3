From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Deleting the "runme" stuff - it is not needed at all, and the run method is fully documented
Date: Mon, 24 Feb 2014 03:16:05 +0000
Message-ID: <1821.patch.ad6bdfaf56b4@nixpkgs.nixlore.dev>
In-Reply-To: <1821@nixpkgs.nixlore.dev>
References: <1821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1821/commits/ad6bdfaf56b4b6a74850c39adde0e6a7d2a3ad20
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/8086tiny/builder.sh        | 26 -------------------
 1 file changed, 26 deletions(-)

diff --git a/pkgs/applications/virtualization/8086tiny/builder.sh b/pkgs/applications/virtualization/8086tiny/builder.sh
index 0f321e067544..36c381bececc 100644
--- a/pkgs/applications/virtualization/8086tiny/builder.sh
+++ b/pkgs/applications/virtualization/8086tiny/builder.sh
@@ -17,29 +17,3 @@ for i in docs/images/*.gif
 do
     install $i $out/share/doc/$name/images
 done
-
-# Refactoring "runme" script
-
-cat << 'EOF' >> run-8086tiny
-#!/bin/sh
-
-# Setting vars: $1 = bios file, $2 = floppy image, $3= harddisk image
-if [ $# -ne 2 -a $# -ne 3 ]; then
-   echo "Usage: $0 <bios file> <floppy image> [harddisk image]"
-   exit 1
-fi
-
-bios="$1"
-floppy="$2"
-hdimage="$3"
-
-clear
-stty cbreak raw -echo min 0
-8086tiny $bios $floppy $hdimage
-stty cooked echo
-
-EOF
-
-patchShebangs run-8086tiny
-install run-8086tiny $out/bin
-
