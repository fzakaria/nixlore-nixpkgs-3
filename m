From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 19:07:10 +0000
Message-ID: <36682.patch.4b8618357217@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682/commits/4b8618357217edab4351724ef225393906316a32
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/bin/sbcl --help` got 0 exit code
- ran `/nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/bin/sbcl --version` and found version 1.4.5
- found 1.4.5 with grep in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5
- found 1.4.5 in filename of file in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5
---
 pkgs/development/compilers/sbcl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 39b84ae6a365..865bcf9e0428 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   name    = "sbcl-${version}";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchurl {
     url    = "mirror://sourceforge/project/sbcl/sbcl/${version}/${name}-source.tar.bz2";
-    sha256 = "1k6v5b8qv7vyxvh8asx6phf2hbapx5pp5p5j47hgnq123fwnh4fa";
+    sha256 = "0h65i8yjnm3aak0ydq177qlygrjcg0chdzxwfxzlagkzs7zjw6cn";
   };
 
   patchPhase = ''
