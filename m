From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_telepathy=5Flogger:_0.8.0_=E2=86=92_0.8.2?=
Date: Mon, 18 Dec 2017 04:24:25 +0000
Message-ID: <32793.patch.76f9a4d7111a@nixpkgs.nixlore.dev>
In-Reply-To: <32793@nixpkgs.nixlore.dev>
References: <32793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32793/commits/76f9a4d7111a362035ee741cd08ea22a27bbd6bc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telepathy/logger/default.nix              | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/logger/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/logger/default.nix
index 0bd6c2e5f2b5..9206aea5c542 100644
--- a/pkgs/applications/networking/instant-messengers/telepathy/logger/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telepathy/logger/default.nix
@@ -3,18 +3,20 @@
 
 stdenv.mkDerivation rec {
   project = "telepathy-logger";
-  name = "${project}-0.8.0";
+  name = "${project}-0.8.2";
 
   src = fetchurl {
     url = "http://telepathy.freedesktop.org/releases/${project}/${name}.tar.bz2";
     sha256 = "18i00l8lnp5dghqmgmpxnn0is2a20pkisxy0sb78hnd2dz0z6xnl";
   };
 
-  NIX_CFLAGS_COMPILE = "-I${dbus_glib.dev}/include/dbus-1.0 -I${dbus_libs.dev}/include/dbus-1.0";
-
-  nativeBuildInputs = [ makeWrapper pkgconfig ];
-  buildInputs = [ dbus_glib libxml2 sqlite telepathy_glib intltool libxslt 
-                  gobjectIntrospection dbus_libs telepathy_glib.python (stdenv.lib.getLib gnome3.dconf) ];
+  nativeBuildInputs = [
+    makeWrapper pkgconfig intltool libxslt gobjectIntrospection
+  ];
+  buildInputs = [
+    dbus_glib libxml2 sqlite telepathy_glib
+    dbus_libs telepathy_glib.python
+  ];
 
   configureFlags = "--enable-call";
 
@@ -24,10 +26,11 @@ stdenv.mkDerivation rec {
       --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Logger service for Telepathy framework";
-    homepage = http://telepathy.freedesktop.org/wiki/Logger ;
-    maintainers = [ ];
-    platforms = stdenv.lib.platforms.gnu; # Arbitrary choice
+    homepage = https://telepathy.freedesktop.org/components/telepathy-logger/;
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.gnu; # Arbitrary choice
   };
 }
