From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_04/10]_libskk:_1.0.4_=E2=86=92_1.0.5?=
Date: Sat, 17 Nov 2018 22:49:33 +0000
Message-ID: <50528.patch.699f124990ef@nixpkgs.nixlore.dev>
In-Reply-To: <50528@nixpkgs.nixlore.dev>
References: <50528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50528/commits/699f124990ef2197674cc649bbe2db3d127b4423
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libskk/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libskk/default.nix b/pkgs/development/libraries/libskk/default.nix
index b64c3e517782..cf943d45b4db 100644
--- a/pkgs/development/libraries/libskk/default.nix
+++ b/pkgs/development/libraries/libskk/default.nix
@@ -1,20 +1,20 @@
 { stdenv, fetchFromGitHub,
   libtool, gettext, pkgconfig,
   vala, gnome-common, gobjectIntrospection,
-  libgee, json-glib, skk-dicts }:
+  libgee, json-glib, skk-dicts, libxkbcommon }:
 
 stdenv.mkDerivation rec {
   name = "libskk-${version}";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "ueno";
     repo = "libskk";
     rev = version;
-    sha256 = "1yvyscr22rrh0jja1bz70jzwi5776jyw39pgbgrx00j79vsv7b51";
+    sha256 = "0y279pcgs3jrsi9vzx086xhz9jbz23dqqijp4agygc9ackp9sxy5";
   };
 
-  buildInputs = [ skk-dicts ];
+  buildInputs = [ skk-dicts libxkbcommon ];
   nativeBuildInputs = [ vala gnome-common gobjectIntrospection libtool gettext pkgconfig ];
   propagatedBuildInputs = [ libgee json-glib ];
 
