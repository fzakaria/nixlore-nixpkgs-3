From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] tqtinterface (tde): init at R14.0.3
Date: Sun, 18 Sep 2016 02:15:31 +0000
Message-ID: <18715.patch.e4611cae1ac6@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/e4611cae1ac6bc3d5dba126c22e85b2a5f3a3ae9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/R14/default.nix             |  1 +
 .../R14/dependencies/tqtinterface/default.nix | 36 +++++++++++++++++++
 .../dependencies/tqtinterface/setup-hook.sh   |  5 +++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tqtinterface/setup-hook.sh

diff --git a/pkgs/desktops/tde/R14/default.nix b/pkgs/desktops/tde/R14/default.nix
index a1c79e914740..2e8e13ee08f1 100644
--- a/pkgs/desktops/tde/R14/default.nix
+++ b/pkgs/desktops/tde/R14/default.nix
@@ -7,5 +7,6 @@ rec {
   tqt3-thread = callPackage ./dependencies/tqt3 { threadSupport = true; };
   tqt3-nothread = callPackage ./dependencies/tqt3 { threadSupport = false; };
   tqt3 = tqt3-thread;
+  tqtinterface = callPackage ./dependencies/tqtinterface { };
 
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
new file mode 100644
index 000000000000..4655b795fea7
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, cmake, coreutils, which, libuuid, tqt3, mesa }:
+
+stdenv.mkDerivation rec {
+
+  name = "tqtinterface-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14.0";
+  minorVer = "3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "14kxq7nlkalgmlxpijs78fr0zr2ha9xykzqfbr7lh3zn0r79k5a3";
+  };
+
+  buildInputs = [ cmake coreutils which libuuid ];
+  propagatedBuildInputs = [ tqt3 mesa ];
+  setupHook = ./setup-hook.sh;
+
+  cmakeFlags = [
+    "-DQT_VERSION=3"
+    "-DQT_PREFIX_DIR=${tqt3}"
+    "-DQT_INCLUDE_DIR=${tqt3}/include"
+    "-DMOC_EXECUTABLE=${tqt3}/bin/tqmoc" ];
+
+  preConfigure = ''
+    cd tqtinterface
+  '';
+
+  meta = with stdenv.lib;{
+    description = "A library interface for TQt";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTores ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/tde/R14/dependencies/tqtinterface/setup-hook.sh b/pkgs/desktops/tde/R14/dependencies/tqtinterface/setup-hook.sh
new file mode 100644
index 000000000000..7dcd9b7df911
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tqtinterface/setup-hook.sh
@@ -0,0 +1,5 @@
+
+export TDEDIR=@out@
+export TDEDIRS=@out@
+export XDG_DATA_DIRS=$XDG_DATA_DIRS:$TDEDIR/share
+export XDG_CONFIG_DIRS=$XDG_CONFIG_DIRS:$TDEDIR/etc/xdg
