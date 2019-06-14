From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mididings: init at 20120419
Date: Fri, 14 Jun 2019 16:20:51 +0000
Message-ID: <63133.patch.e7bab3120530@nixpkgs.nixlore.dev>
In-Reply-To: <63133@nixpkgs.nixlore.dev>
References: <63133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63133/commits/e7bab3120530d91a2400a35306dc9ab5cc344f6d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mididings/default.nix | 35 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/audio/mididings/default.nix

diff --git a/pkgs/tools/audio/mididings/default.nix b/pkgs/tools/audio/mididings/default.nix
new file mode 100644
index 000000000000..09703db8c764
--- /dev/null
+++ b/pkgs/tools/audio/mididings/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, pythonPackages, fetchurl, pkgconfig, glib, alsaLib, libjack2, libsmf }:
+
+pythonPackages.buildPythonApplication rec {
+  version = "20120419";
+  pname = "mididings";
+
+  src = fetchurl {
+    url = "http://das.nasophon.de/download/mididings-${version}.tar.gz";
+    sha256 = "0kfbryffl3568ilnh8r13xza8ikn1cf7mi31x65vmx891qlyr13z";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ glib alsaLib libjack2 pythonPackages.boost libsmf ];
+  propagatedBuildInputs = with pythonPackages; [ decorator ]
+    # for livedings
+    ++ [ tkinter pyliblo ]
+    # for mididings.extra
+    ++ [ dbus-python pyinotify ];
+
+  setupPyBuildFlags = [ "--enable-smf" ];
+
+  preBuild = with stdenv.lib.versions; ''
+    substituteInPlace setup.py \
+      --replace /usr/lib "${pythonPackages.boost}/lib" \
+      --replace boost_python "boost_python${major pythonPackages.python.version}${minor pythonPackages.python.version}"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A MIDI router and processor based on Python, supporting ALSA and JACK MIDI";
+    homepage = "http://das.nasophon.de/mididings";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.gnidorah ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 889684d3fa94..754745bae851 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1695,6 +1695,8 @@ in
 
   metabase = callPackage ../servers/metabase { };
 
+  mididings = callPackage ../tools/audio/mididings { };
+
   miniserve = callPackage ../tools/misc/miniserve { };
 
   mkspiffs = callPackage ../tools/filesystems/mkspiffs { };
