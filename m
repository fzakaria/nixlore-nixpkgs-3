From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/7]_umockdev:_0.8.13_=E2=86=92_0.11?=
Date: Sat, 17 Feb 2018 03:11:08 +0000
Message-ID: <35065.patch.cf1fb92b9e8f@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065/commits/cf1fb92b9e8f8e3644a4738bceeb09d46d36694e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/umockdev/default.nix            | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
index fdf882ce817e..09016bd9c2c7 100644
--- a/pkgs/development/libraries/umockdev/default.nix
+++ b/pkgs/development/libraries/umockdev/default.nix
@@ -1,25 +1,21 @@
-{ stdenv, fetchFromGitHub, autoreconfHook
-, pkgconfig, glib, systemd, libgudev, vala  }:
+{ stdenv, fetchFromGitHub, automake, autoconf, libtool, gtk_doc
+, pkgconfig, glib, systemd, libgudev, vala }:
 
 stdenv.mkDerivation rec {
-  name = "umockdev";
-  version = "0.8.13";
+  name = "umockdev-${version}";
+  version = "0.11";
 
   src = fetchFromGitHub {
     owner = "martinpitt";
     repo = "umockdev";
     rev = version;
-    sha256 ="0bw2dpshlgbdwg5mhq4j22z474llpqix8pxii63r2bk5nhjc537k";
+    sha256 ="1gpk2f03nad4qv084hx7549d68cqc1xibxm0ncanafm5xjz1hp55";
   };
 
-  buildInputs = [ glib systemd libgudev vala ];
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = [ glib systemd libgudev ];
+  nativeBuildInputs = [ automake autoconf libtool gtk_doc pkgconfig vala ];
 
-  ### docs/gtk-doc.make not found
-  prePatch = ''
-    sed -i 's|include $(top_srcdir)/docs/gtk-doc.make||g' docs/reference/Makefile.am
-   sed -i 's|+=|=|g' docs/reference/Makefile.am
-   '';
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
 
   meta = with stdenv.lib; {
     description = "Mock hardware devices for creating unit tests";
