From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] corrected the things joachifm suggested in the pr
Date: Sat, 18 Feb 2017 12:23:56 +0000
Message-ID: <22938.patch.448cbb36723f@nixpkgs.nixlore.dev>
In-Reply-To: <22938@nixpkgs.nixlore.dev>
References: <22938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22938/commits/448cbb36723fd325e12569806e8d6428c5850069
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/btrfs-dedupe/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/filesystems/btrfs-dedupe/default.nix b/pkgs/tools/filesystems/btrfs-dedupe/default.nix
index 1f109aff7b4d..2cd1e8162c62 100644
--- a/pkgs/tools/filesystems/btrfs-dedupe/default.nix
+++ b/pkgs/tools/filesystems/btrfs-dedupe/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, fetchgit, rustPlatform, lzo, zlib }:
+{ stdenv, fetchurl, rustPlatform, lzo, zlib }:
 
 with rustPlatform;
 
 buildRustPackage rec {
   name = "btrfs-dedupe-${version}";
-  version = "1.0.3-git";
+  version = "1.1.0";
 
-  src = fetchgit {
-    url = "https://gitlab.wellbehavedsoftware.com/well-behaved-software/btrfs-dedupe.git";
-    rev = "72c6a301";
-    sha256 = "1qf3kyi7ir408d321pj2qffdnngam5g2zarb0952bm50aqcl3bh0";
+
+  src = fetchurl {
+    url = "https://gitlab.wellbehavedsoftware.com/well-behaved-software/btrfs-dedupe/repository/archive.tar.bz2?ref=72c6a301d20f935827b994db210bf0a1e121273a";
+    sha256 = "0qy1g4crhfgs2f5cmrsjv6qscg3r66gb8n6sxhimm9ksivhjyyjp";
   };
 
   depsSha256 = "04jlz7nzsmg86i73w75i8rmlbk635xrg8m1dfac8h17dwb29yj6a";
@@ -22,6 +22,5 @@ buildRustPackage rec {
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with maintainers; [ ikervagyok ];
-    broken = true;
   };
 }
