From: "E26D48B308C7C1C39CD3C3E686B35D9789EBE4A5" <thetoddluci0@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiftags: 1.01 -> 1.02
Date: Wed, 30 Dec 2026 04:15:07 +0000
Message-ID: <609269.patch.317de9308be1@nixpkgs.nixlore.dev>
In-Reply-To: <609269@nixpkgs.nixlore.dev>
References: <609269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609269/commits/317de9308be16baa41f8e2641ecd352917ebe97d
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves CVE-2024-42851 and CVE-2023-50671
---
 pkgs/by-name/ex/exiftags/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ex/exiftags/package.nix b/pkgs/by-name/ex/exiftags/package.nix
index 4e454eec54bf..a1ae40e8f927 100644
--- a/pkgs/by-name/ex/exiftags/package.nix
+++ b/pkgs/by-name/ex/exiftags/package.nix
@@ -6,21 +6,15 @@
 
 stdenv.mkDerivation rec {
   pname = "exiftags";
-  version = "1.01";
+  version = "1.02";
 
   src = fetchurl {
     url = "https://johnst.org/sw/exiftags/exiftags-${version}.tar.gz";
-    sha256 = "194ifl6hybx2a5x8jhlh9i56k3qfc6p2l72z0ii1b7v0bzg48myr";
+    sha256 = "sha256-TGx9f8BZaGATzFVbJR3Vriczw376FqYBsOomzhd+G3o=";
   };
 
   patchPhase = ''
     sed -i -e s@/usr/local@$out@ Makefile
-
-    substituteInPlace makers.h \
-      --replace-fail "void (*propfun)();" "void (*propfun)(struct exifprop *, struct exiftags *);" \
-      --replace-fail "struct ifd *(*ifdfun)();" "struct ifd *(*ifdfun)(u_int32_t, struct tiffmeta *);"
-    substituteInPlace canon.c \
-      --replace-fail "int (*valfun)()" "int (*valfun)(struct exifprop *, struct exifprop *, unsigned char *, struct exiftags *)"
   '';
 
   preInstall = ''
@@ -33,9 +27,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.free;
     maintainers = [ ];
     platforms = with lib.platforms; unix;
-    knownVulnerabilities = [
-      "CVE-2023-50671"
-      "CVE-2024-42851"
-    ];
   };
 }
