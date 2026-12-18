From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pesign: 116 -> 117
Date: Fri, 18 Dec 2026 03:58:45 +0000
Message-ID: <604053.patch.43ee4b511358@nixpkgs.nixlore.dev>
In-Reply-To: <604053@nixpkgs.nixlore.dev>
References: <604053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604053/commits/43ee4b511358d6face50a8d488a5a3b7543b655d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rhboot/pesign/releases/tag/117

Drop the gcc 14 and glibc 2.44 build fix patches, which upstream already
includes in 117.

Assisted-by: Claude Code
---
 pkgs/by-name/pe/pesign/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pe/pesign/package.nix b/pkgs/by-name/pe/pesign/package.nix
index 989062b68f41..c89ff4043a78 100644
--- a/pkgs/by-name/pe/pesign/package.nix
+++ b/pkgs/by-name/pe/pesign/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   pkg-config,
   nss,
   efivar,
@@ -14,30 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pesign";
-  version = "116";
+  version = "117";
 
   src = fetchFromGitHub {
     owner = "rhboot";
     repo = "pesign";
     tag = finalAttrs.version;
-    hash = "sha256-cuOSD/ZHkilgguDFJviIZCG8kceRWw2JgssQuWN02Do=";
+    hash = "sha256-lMaHsf/kIjxPyQ/Yh08yyNSimZZi9tFmBj4vXJ32zHM=";
   };
 
-  patches = [
-    # fix build with gcc14
-    # https://github.com/rhboot/pesign/pull/119
-    (fetchpatch2 {
-      url = "https://github.com/rhboot/pesign/commit/1f9e2fa0b4d872fdd01ca3ba81b04dfb1211a187.patch?full_index=1";
-      hash = "sha256-viVM4Z0jAEAWC3EdJVHcWe21aQskH5XE85lOd6Xd/qU=";
-    })
-
-    # fix build w/ glibc-2.44
-    (fetchpatch2 {
-      url = "https://github.com/rhboot/pesign/commit/419d63a8b6434f94b57730bb8a58a32a0bb199aa.patch?full_index=1";
-      hash = "sha256-/o0QknZ1IDFwmsQAt1IENx7tr8WRNJS3wl84cHzprzA=";
-    })
-  ];
-
   # nss-util is missing because it is already contained in nss
   # Red Hat seems to be shipping a separate nss-util:
   # https://centos.pkgs.org/7/centos-x86_64/nss-util-devel-3.44.0-4.el7_7.x86_64.rpm.html
