From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] make-iso9660-image.sh: enable joliet extension
Date: Thu, 09 Apr 2020 23:39:39 +0000
Message-ID: <84863.patch.84b906d5c44c@nixpkgs.nixlore.dev>
In-Reply-To: <84863@nixpkgs.nixlore.dev>
References: <84863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84863/commits/84b906d5c44c0cd666b1f0ea28a9d1114e97a1b9
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is per the advice of the osinfo-db maintainers https://gitlab.com/libosinfo/osinfo-db/-/merge_requests/107#note_313094852

(cherry picked from commit f59aa66fc154e2c9995ed51715ec6e5515f77be4)
---
 nixos/lib/make-iso9660-image.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
index b7b1ab52a637..d4633d2c8d16 100644
--- a/nixos/lib/make-iso9660-image.sh
+++ b/nixos/lib/make-iso9660-image.sh
@@ -107,6 +107,7 @@ xorriso="xorriso
  -publisher nixos
  -graft-points
  -full-iso9660-filenames
+ -joliet
  ${isoBootFlags}
  ${usbBootFlags}
  ${efiBootFlags}
