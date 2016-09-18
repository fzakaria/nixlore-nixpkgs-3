From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] libart-lgpl (tde): init at R14.0.3
Date: Sun, 18 Sep 2016 02:15:34 +0000
Message-ID: <18715.patch.e19bde5ec744@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/e19bde5ec744f0ffad6e124d25e995b2fe3a5708
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/R14/default.nix             |  5 ++-
 .../R14/dependencies/libart-lgpl/default.nix  | 34 +++++++++++++++++++
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix

diff --git a/pkgs/desktops/tde/R14/default.nix b/pkgs/desktops/tde/R14/default.nix
index 83800a0d616f..45b9a84a043a 100644
--- a/pkgs/desktops/tde/R14/default.nix
+++ b/pkgs/desktops/tde/R14/default.nix
@@ -4,9 +4,12 @@ rec {
 
   #### Dependencies
 
+  tqt3 = tqt3-thread;
   tqt3-thread = callPackage ./dependencies/tqt3 { threadSupport = true; };
   tqt3-nothread = callPackage ./dependencies/tqt3 { threadSupport = false; };
-  tqt3 = tqt3-thread;
   tqtinterface = callPackage ./dependencies/tqtinterface { };
   arts = callPackage ./dependencies/arts { };
+  dbus-tqt = callPackage ./dependencies/dbus-tqt { };
+  dbus-1-tqt = callPackage ./dependencies/dbus-1-tqt { };
+  libart-lgpl = callPackage ./dependencies/libart-lgpl { };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix b/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
new file mode 100644
index 000000000000..2fd8d25e8f81
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, pkgconfig }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+
+  name = "libart-lgpl-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14.0";
+  minorVer = "3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "0gnzdml05ggc95cv069in72glagmn98bs10lyhmvh8k1snxqdj6h";
+  };
+
+  buildInputs = [ pkgconfig ];
+
+  configureFlags = ''
+    --enable-ansi
+  '';
+
+  preConfigure = ''
+    cd libart-lgpl
+  '';
+
+  meta = with stdenv.lib;{
+    description = "A 2D drawing library";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTores ];
+    platforms = platforms.linux;
+  };
+}
+# Warning: autotool build, will be deprecated by cmake in the future
