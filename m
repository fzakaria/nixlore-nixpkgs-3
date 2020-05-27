From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deepin.dde-qt-dbus-factory: 5.0.1 -> 5.1.0.1
Date: Wed, 27 May 2020 02:51:51 +0000
Message-ID: <89002.patch.904e0516a354@nixpkgs.nixlore.dev>
In-Reply-To: <89002@nixpkgs.nixlore.dev>
References: <89002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89002/commits/904e0516a3542d23f585fffe1d9acba1917f0b4b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix b/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
index c7efb0f4b044..f6006232258d 100644
--- a/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
+++ b/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dde-qt-dbus-factory";
-  version = "5.0.1";
+  version = "5.1.0.1";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "1wbh4jgvy3c09ivy0vvfk0azkg4d2sv37y23c9rq49jb3sakcjgm";
+    sha256 = "1bfl8dhm5ms93kxlfdvn08ax8h7ab64z8hsdfdrn86mwhlkvm1lq";
   };
 
   nativeBuildInputs = [
@@ -29,6 +29,10 @@ stdenv.mkDerivation rec {
       libdframeworkdbus/libdframeworkdbus.pro
   '';
 
+  qmakeFlags = [
+    "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
+  ];
+
   enableParallelBuilding = true;
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
