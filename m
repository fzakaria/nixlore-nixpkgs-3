From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] tqca-tls (tde): init at R14.0.3
Date: Sun, 18 Sep 2016 02:15:35 +0000
Message-ID: <18715.patch.fac5277d2d20@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/fac5277d2d2072e76a55200ed6b6f5b858757c21
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/R14/default.nix             |  1 +
 .../tde/R14/dependencies/arts/default.nix     |  2 +-
 .../R14/dependencies/dbus-1-tqt/default.nix   |  2 +-
 .../tde/R14/dependencies/dbus-tqt/default.nix |  2 +-
 .../R14/dependencies/libart-lgpl/default.nix  |  2 +-
 .../tde/R14/dependencies/tqca-tls/default.nix | 44 +++++++++++++++++++
 .../R14/dependencies/tqtinterface/default.nix |  2 +-
 7 files changed, 50 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix

diff --git a/pkgs/desktops/tde/R14/default.nix b/pkgs/desktops/tde/R14/default.nix
index 45b9a84a043a..e053f146d366 100644
--- a/pkgs/desktops/tde/R14/default.nix
+++ b/pkgs/desktops/tde/R14/default.nix
@@ -12,4 +12,5 @@ rec {
   dbus-tqt = callPackage ./dependencies/dbus-tqt { };
   dbus-1-tqt = callPackage ./dependencies/dbus-1-tqt { };
   libart-lgpl = callPackage ./dependencies/libart-lgpl { };
+  tqca-tls = callPackage ./dependencies/tqca-tls { };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/arts/default.nix b/pkgs/desktops/tde/R14/dependencies/arts/default.nix
index 1cb845ad22bb..ac213730baac 100644
--- a/pkgs/desktops/tde/R14/dependencies/arts/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/arts/default.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     description = "Analog Real-Time Synthesizer";
     homepage = http://www.trinitydesktop.org;
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTores ];
+    maintainers = [ maintainers.AndersonTorres ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
index 2b2159c1fbfb..876552610141 100644
--- a/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec{
     description = "A backport of Harald Fernengel's Qt4 D-bus bindings";
     homepage = http://www.trinitydesktop.org;
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTores ];
+    maintainers = [ maintainers.AndersonTorres ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
index 49678bc564c0..2bc949c57b79 100644
--- a/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec{
     description = "D-Bus API bindings for TDE";
     homepage = http://www.trinitydesktop.org;
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTores ];
+    maintainers = [ maintainers.AndersonTorres ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix b/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
index 2fd8d25e8f81..9204e375375e 100644
--- a/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "A 2D drawing library";
     homepage = http://www.trinitydesktop.org;
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTores ];
+    maintainers = [ maintainers.AndersonTorres ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix b/pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix
new file mode 100644
index 000000000000..1f5481eba2fe
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchurl, pkgconfig
+, openssl, tqtinterface, tqt3 }:
+
+stdenv.mkDerivation rec{
+
+  name = "tqca-tls-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14";
+  minorVer = "0.3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "0ihbrn997w0sh2lxjikkc054igshp3x411kz899dpabrs9cq3n42";
+  };
+  
+  buildInputs = [ pkgconfig ];
+  propagatedBuildInputs = [ openssl tqtinterface ];
+
+  patchPhase = ''
+    sed -i -e "s|/usr/include/tqt|${tqtinterface}/include/tqt|" tqca-tls/configure
+    sed -i -e '/for p in/ s|/usr|/FAIL|g' tqca-tls/configure
+  '';
+
+  preConfigure = "cd tqca-tls";
+
+  dontAddPrefix = true;
+  configureFlags = "--debug --qtdir=${tqt3} --with-openssl-inc=${openssl.dev}/include --with-openssl-lib=${openssl.out}/lib";
+
+  installPhase = ''
+    mkdir -p $out/plugins/crypto
+    cp libtqca-tls.so $out/plugins/crypto
+  '';
+
+  meta = with stdenv.lib;{
+    description = "A plugin to provide TLS capability to programs using TQCA";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+  };
+}
+# Warning: autotool build, will be deprecated by cmake in the future
+# Warning: essentially broken, it uses some strange assumptions and I don't
+# understand clearly the purpose of some variables
diff --git a/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
index aec028f623c3..8bd201511a83 100644
--- a/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "A library interface for TQt";
     homepage = http://www.trinitydesktop.org;
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTores ];
+    maintainers = [ maintainers.AndersonTorres ];
     platforms = platforms.linux;
   };
 }
