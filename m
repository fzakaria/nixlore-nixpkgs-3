From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwipe: 0.42 -> 0.43.2
Date: Thu, 17 Dec 2026 10:22:04 +0000
Message-ID: <603625.patch.54fa40345227@nixpkgs.nixlore.dev>
In-Reply-To: <603625@nixpkgs.nixlore.dev>
References: <603625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603625/commits/54fa403452273061ea8287673eb3d5679376afd8
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martijnvanbrummelen/nwipe/compare/v0.42...v0.43.2
---
 pkgs/by-name/nw/nwipe/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nw/nwipe/package.nix b/pkgs/by-name/nw/nwipe/package.nix
index dae2715e4408..399ba05df795 100644
--- a/pkgs/by-name/nw/nwipe/package.nix
+++ b/pkgs/by-name/nw/nwipe/package.nix
@@ -11,17 +11,18 @@
   hdparm,
   smartmontools,
   dmidecode,
+  libnvme,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nwipe";
-  version = "0.42";
+  version = "0.43.2";
 
   src = fetchFromGitHub {
     owner = "martijnvanbrummelen";
     repo = "nwipe";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gSSOS7hY9/xESJrmU7FBSXwa3O2YloPI7pQ+8KKW2dM=";
+    sha256 = "sha256-m4miq/oSgXY1kVxYOPVDs50SQ3izIDopOQ/XhIWbQu4=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     parted
     libconfig
+    libnvme
   ];
 
   postInstall = ''
