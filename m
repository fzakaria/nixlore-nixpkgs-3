From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvdpau: pull a few upstream commits
Date: Mon, 04 Feb 2019 10:41:56 +0000
Message-ID: <55189.patch.c6566f2c24a1@nixpkgs.nixlore.dev>
In-Reply-To: <55189@nixpkgs.nixlore.dev>
References: <55189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55189/commits/c6566f2c24a13d29388b4f1ff8a3a261f3ffa798
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libvdpau/default.nix            | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libvdpau/default.nix b/pkgs/development/libraries/libvdpau/default.nix
index dd3703e6aebd..a46b15efc810 100644
--- a/pkgs/development/libraries/libvdpau/default.nix
+++ b/pkgs/development/libraries/libvdpau/default.nix
@@ -1,17 +1,30 @@
-{ stdenv, fetchurl, pkgconfig, xorg, libGL_driver }:
+{ stdenv, fetchurl, pkgconfig, xorg, libGL_driver
+, fetchFromGitLab, autoreconfHook
+}:
 
 stdenv.mkDerivation rec {
   name = "libvdpau-${version}";
-  version = "1.1.1";
-
+  version = "1.1.1.p1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "vdpau";
+    repo = "libvdpau";
+    # The only "more substatial" change atop 1.1.1 is
+    # https://gitlab.freedesktop.org/vdpau/libvdpau/commit/53eeb07f
+    rev = "52a6ea26";
+    sha256 = "02bz5w789vyzrfs3hvl698faa8ayy8ads7j6l418dalhfwz3q550";
+  };
+  /*
   src = fetchurl {
     url = "https://people.freedesktop.org/~aplattner/vdpau/${name}.tar.bz2";
-    sha256 = "857a01932609225b9a3a5bf222b85e39b55c08787d0ad427dbd9ec033d58d736";
+    sha256 = "857a01932609225b9a3a5bf222b85e39b55c08787d0ad427dbd9ec033d58d736"; # 1.1.1
   };
+  */
 
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig autoreconfHook ];
   buildInputs = with xorg; [ xorgproto libXext ];
 
   propagatedBuildInputs = [ xorg.libX11 ];
