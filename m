From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] dbus-tqt (tde): init at R14.0.3
Date: Sun, 18 Sep 2016 02:15:33 +0000
Message-ID: <18715.patch.e55745d5c074@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/e55745d5c07432042bc23f08131982ddf5338b03
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, dbus-1-tqt is in this commit.
---
 .../R14/dependencies/dbus-1-tqt/default.nix   | 28 +++++++++++++++++++
 .../tde/R14/dependencies/dbus-tqt/default.nix | 27 ++++++++++++++++++
 .../tde/R14/dependencies/tqt3/default.nix     |  1 +
 .../R14/dependencies/tqtinterface/default.nix |  4 +--
 4 files changed, 58 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
 create mode 100644 pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix

diff --git a/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
new file mode 100644
index 000000000000..2b2159c1fbfb
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, cmake, pkgconfig, dbus
+, tqtinterface }:
+
+stdenv.mkDerivation rec{
+
+  name = "dbus-1-tqt-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14";
+  minorVer = "0.3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "1badq4x7lflgdwp8155ljv6f2wr5byy899lpg6ca6s2p3rmd4jjm";
+  };
+  
+  buildInputs = [ cmake pkgconfig ];
+  propagatedBuildInputs = [ dbus tqtinterface ];
+
+  preConfigure = "cd dbus-1-tqt";
+
+  meta = with stdenv.lib;{
+    description = "A backport of Harald Fernengel's Qt4 D-bus bindings";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTores ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
new file mode 100644
index 000000000000..49678bc564c0
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, pkgconfig, cmake, dbus-1-tqt }:
+
+stdenv.mkDerivation rec{
+
+  name = "dbus-tqt-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14";
+  minorVer = "0.3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "13l2ah204y5bbp7zpqgpsis3abvpkayqq38r30dnm5nn6vg7d9zb";
+  };
+
+  buildInputs = [ pkgconfig cmake ];
+  propagatedBuildInputs = [ dbus-1-tqt ];
+
+  preConfigure = "cd dbus-tqt";
+
+  meta = with stdenv.lib;{
+    description = "D-Bus API bindings for TDE";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTores ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix b/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
index 1a9b6d6dcc0c..7d515eb34875 100644
--- a/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
@@ -151,3 +151,4 @@ stdenv.mkDerivation rec {
 }
 # Heavily based on QT-3 expression
 # TODO: multiple inputs
+# Warning: autotool build, will be deprecated by cmake in the future
diff --git a/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
index 4655b795fea7..aec028f623c3 100644
--- a/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "14kxq7nlkalgmlxpijs78fr0zr2ha9xykzqfbr7lh3zn0r79k5a3";
   };
 
-  buildInputs = [ cmake coreutils which libuuid ];
-  propagatedBuildInputs = [ tqt3 mesa ];
+  buildInputs = [ cmake coreutils which ];
+  propagatedBuildInputs = [ tqt3 mesa libuuid ];
   setupHook = ./setup-hook.sh;
 
   cmakeFlags = [
