From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] nixos: iso-image: removed sketchy escaping of '=' for xorriso
Date: Sun, 26 Oct 2014 20:37:13 +0000
Message-ID: <4678.patch.deb7b8d679ce@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/deb7b8d679ce605de1099b8c2f40303a7fa1e209
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-iso9660-image.sh | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
index 7b08d5977c29..64568267628f 100644
--- a/nixos/lib/make-iso9660-image.sh
+++ b/nixos/lib/make-iso9660-image.sh
@@ -83,12 +83,6 @@ for ((n = 0; n < ${#objects[*]}; n++)); do
     fi
 done
 
-# Escape filenames that contain '='.
-# TODO: Handle this properly. This fails for filenames
-#       that contain multiple '=' symbols.
-cat pathlist | sed -e 's/=\(.*\)=\(.*\)=/\\=\1=\2\\=/g' | tee pathlist.safer
-
-
 mkdir -p $out/iso
 
 xorriso="xorriso
@@ -103,7 +97,7 @@ xorriso="xorriso
  ${usbBootFlags}
  ${efiBootFlags}
  -r
- -path-list pathlist.safer
+ -path-list pathlist
  --sort-weight 0 /
  --sort-weight 1 /isolinux" # Make sure isolinux is near the beginning of the ISO
 
