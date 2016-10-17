From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeconnect: let dbus activate via systemd
Date: Mon, 17 Oct 2016 10:57:43 +0000
Message-ID: <19622.patch.ec84a18ee06c@nixpkgs.nixlore.dev>
In-Reply-To: <19622@nixpkgs.nixlore.dev>
References: <19622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19622/commits/ec84a18ee06c3beebec7c1e56a0e409d9209f39b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kdeconnect/default.nix | 43 ++++++++++++++++---
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/kdeconnect/default.nix b/pkgs/applications/misc/kdeconnect/default.nix
index ecf3e38aeb04..fad7590177d9 100644
--- a/pkgs/applications/misc/kdeconnect/default.nix
+++ b/pkgs/applications/misc/kdeconnect/default.nix
@@ -12,15 +12,41 @@
 , qca-qt5
 , libfakekey
 , libXtst
+, writeText
 }:
 
-stdenv.mkDerivation rec {
+let
+  busName = "org.kde.kdeconnect";
+  serviceName = "kdeconnectd.service";
+
+  dbus = writeText "dbus-${serviceName}" ''
+    [D-BUS Service]
+    Name=${busName}
+    Exec=@out@/lib/libexec/kdeconnectd
+    SystemdService=dbus-${busName}.service
+  '';
+
+  service = writeText serviceName ''
+    [Unit]
+    Description=KDE Connect daemon
+
+    [Service]
+    Type=dbus
+    BusName=${busName}
+    ExecStart=@out@/lib/libexec/kdeconnectd
+    ExecStop=${kdbusaddons}/bin/kquitapp5 kdeconnectd
+    Restart=on-failure
+    PrivateTmp=true
+    Slice=kde.slice
+  '';
+
+in stdenv.mkDerivation rec {
   name = "kdeconnect-${version}";
-  version = "1.0";
+  version = "1.0.1";
 
   src = fetchurl {
-    url = http://download.kde.org/stable/kdeconnect/1.0/src/kdeconnect-kde-1.0.tar.xz;
-    sha256 = "0pd8qw0w6akc7yzmsr0sjkfj3nw6rgm5xvq41g61ak8pp05syzr0";
+    url = "http://download.kde.org/stable/kdeconnect/${version}/src/kdeconnect-kde-${version}.tar.xz";
+    sha256 = "00p1njkp80lhnpjs82b1xgkzb58xwbgycll1z74hzq32icrwqfsm";
   };
 
   buildInputs = [
@@ -42,6 +68,14 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapQtProgram "$out/bin/kdeconnect-cli"
+
+    mkdir -p $out/lib/systemd/user $out/share/dbus-1/services
+    sed "s|@out@|$out|g" ${service} > $out/lib/systemd/user/${serviceName}
+    ln -sr $out/lib/systemd/user/${serviceName} $out/lib/systemd/user/dbus-${busName}.service
+
+    rm -f $out/etc/xdg/autostart/${serviceName}
+
+    sed "s|@out@|$out|g" ${dbus} > $out/share/dbus-1/services/${busName}.service
   '';
 
   meta = {
@@ -50,5 +84,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ fridh ];
     homepage = https://community.kde.org/KDEConnect;
   };
-
 }
