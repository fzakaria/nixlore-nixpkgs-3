From: "Sebastian Hagen" <sh_c_git@memespace.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ed: Add fedoraproject mirror.
Date: Sun, 08 Jan 2017 21:25:17 +0000
Message-ID: <21757.patch.9fd495da9b2e@nixpkgs.nixlore.dev>
In-Reply-To: <21757@nixpkgs.nixlore.dev>
References: <21757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21757/commits/9fd495da9b2e23f6a81da88ed5d224f25960d835
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing URL has gone dark; this commit adds one from fedoraproject.org
that still works. We put the new mirror first since ed is in the bootstrap
path, and 16.09 bootstrap doesn't try later URLs.

(cherry picked from commit 547b203b9a28968bba9e9902dbff4600779ed75b)
---
 pkgs/applications/editors/ed/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
index 650a551cb601..680b7f8a0307 100644
--- a/pkgs/applications/editors/ed/default.nix
+++ b/pkgs/applications/editors/ed/default.nix
@@ -2,6 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "ed-1.13";
+  file_md5 = "fb8ffc8d8072e13dd5799131e889bfa5"; # for fedora mirror
 
   src = fetchurl {
     # gnu only provides *.lz tarball, which is unfriendly for stdenv bootstrapping
@@ -9,7 +10,10 @@ stdenv.mkDerivation rec {
     # When updating, please make sure the sources pulled match those upstream by
     # Unpacking both tarballs and running `find . -type f -exec sha256sum \{\} \; | sha256sum`
     # in the resulting directory
-    url = "http://fossies.org/linux/privat/${name}.tar.bz2";
+    urls = [
+      "http://pkgs.fedoraproject.org/repo/extras/ed/${name}.tar.bz2/${file_md5}/${name}.tar.bz2"
+      "http://fossies.org/linux/privat/${name}.tar.bz2"
+    ];
     sha256 = "1iym2fsamxr886l3sz8lqzgf00bip5cr0aly8jp04f89kf5mvl0j";
   };
 
