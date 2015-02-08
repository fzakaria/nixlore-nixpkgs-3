From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] radeontop: use fetchFromGitHub
Date: Sun, 08 Feb 2015 19:22:21 +0000
Message-ID: <6237.patch.88b0c58ad040@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/88b0c58ad04096533563a4893e6c74f6fd1bdfce
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/radeontop/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/radeontop/default.nix b/pkgs/os-specific/linux/radeontop/default.nix
index 921021833c1a..065a550215ad 100644
--- a/pkgs/os-specific/linux/radeontop/default.nix
+++ b/pkgs/os-specific/linux/radeontop/default.nix
@@ -1,13 +1,14 @@
-{ stdenv, fetchgit, pkgconfig, gettext, ncurses, libdrm, libpciaccess }:
+{ stdenv, fetchFromGitHub, pkgconfig, gettext, ncurses, libdrm, libpciaccess }:
 
-stdenv.mkDerivation rec {
+let version = "v0.8-8-g575a416"; in
+stdenv.mkDerivation {
   name = "radeontop-${version}";
-  version = "v0.8-8-g575a416";
 
-  src = fetchgit {
-    url = git://github.com/clbr/radeontop.git;
+  src = fetchFromGitHub {
+    sha256 = "1pnss3765256m475dscv1mqrs10ab9lh56hpyxc5iyfq0qck4fym";
     rev = "575a416596dbedb25bc6f3f0b16a0e2296fbb9bb";
-    sha256 = "6100a7159384cfcd71e59ef7096450e975d01786ee4e3a7cf9c0e56045c4ac91";
+    repo = "radeontop";
+    owner = "clbr";
   };
 
   buildInputs = [ pkgconfig gettext ncurses libdrm libpciaccess ];
