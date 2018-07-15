From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dRonin: init at 2018-06-30
Date: Sun, 15 Jul 2018 17:20:02 +0000
Message-ID: <43572.patch.7403ec028610@nixpkgs.nixlore.dev>
In-Reply-To: <43572@nixpkgs.nixlore.dev>
References: <43572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43572/commits/7403ec028610e359dd528e3692437e15bceefae0
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/dronin/default.nix       | 120 ++++++++++++++++++
 .../science/robotics/dronin/git-hash.patch    |  15 +++
 .../science/robotics/dronin/qt-version.patch  |  26 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 163 insertions(+)
 create mode 100644 pkgs/applications/science/robotics/dronin/default.nix
 create mode 100644 pkgs/applications/science/robotics/dronin/git-hash.patch
 create mode 100644 pkgs/applications/science/robotics/dronin/qt-version.patch

diff --git a/pkgs/applications/science/robotics/dronin/default.nix b/pkgs/applications/science/robotics/dronin/default.nix
new file mode 100644
index 000000000000..1939f0d51623
--- /dev/null
+++ b/pkgs/applications/science/robotics/dronin/default.nix
@@ -0,0 +1,120 @@
+{ stdenv, fetchgit, which, python3, gcc-arm-embedded, git, zip, unzip
+, file, dpkg , fakeroot, zlib, libudev, qt59, overrideCC, gcc_multi
+, breakpad, qbs, lib, qtcreator
+}:
+
+let
+  # The simulator is a 32 bit executable
+  stdenv_multi = overrideCC stdenv gcc_multi;
+
+  qt = with qt59;
+       env "qt-dronin-${qtbase.version}" [
+         qtimageformats
+         qttools # for lrelease
+         qtcharts
+         qtdeclarative
+         qtmultimedia
+         qtxmlpatterns
+         qtserialport
+         qtsvg
+       ];
+
+in
+
+stdenv_multi.mkDerivation rec {
+  name = "dRonin-${version}";
+
+  version = "2018-06-30";
+
+  src =
+    fetchgit {
+      url = "https://github.com/d-ronin/dRonin.git";
+      rev = "3a866925d6148e33e0620c94c5940413574a7247";
+      sha256 = "0nf5sg6f645nv9mhs7r6bvc2fq4slvhkpi4wvchw0cmz7sq4yd90";
+      leaveDotGit = true;
+    };
+
+  # The build requires the hash of the ancestor for some reason, replace that
+  # with zeros
+  # Also use our version of Qt
+  patches = [ ./git-hash.patch ./qt-version.patch ];
+
+  GCS_BUILD_CONF = "release";
+  FLIGHT_BUILD_CONF = "release";
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    which
+    python3
+    gcc-arm-embedded
+    git
+    zip
+    unzip
+    file
+    dpkg
+    fakeroot
+  ];
+
+  buildInputs = [
+    zlib
+    libudev
+    breakpad
+    qt59.qtbase
+    qt59.qtserialport
+    qt59.qtsvg
+  ];
+
+  postPatch = ''
+    # The simulator builds as a 32 bit executable, make the 32 bit library and
+    # header available as $NIX_LDFLAGS contains only 64-bit ones.
+    substituteInPlace flight/PiOS/posix/library.mk --replace '-m32' \
+      '-m32 -L${stdenv_multi.cc.libc.out}/lib/32 -I${stdenv_multi.cc.libc.dev}/include'
+
+    patchShebangs .
+  '';
+
+  preBuild = ''
+    mkdir -p tools
+    ln -s ${gcc-arm-embedded} tools/gcc-arm-none-eabi-6-2017-q2-update
+
+    mkdir -p tools/breakpad
+    ln -s ${breakpad} tools/breakpad/20170922
+
+    mkdir -p tools/Qt5.9.3/5.9.3/gcc_64
+    mkdir -p tools/Qt5.9.3/Tools
+    ln -s ${qt}/lib/qt-5.9/* tools/Qt5.9.3/5.9.3/gcc_64/
+    ln -s ${qt}/bin tools/Qt5.9.3/5.9.3/gcc_64/bin
+    ln -s ${qtcreator} tools/Qt5.9.3/Tools/QtCreator
+  '';
+
+  buildPhase = ''
+    export PACKAGE_DIR="$out"
+    runHook preBuild
+
+    # The makefiles seem to be a little broken, and don't specify these
+    # dependencies of package_all_compress correctly, build them explicitly
+    # here
+    make simulation -j $NIX_BUILD_CORES
+    make gcs -j $NIX_BUILD_CORES
+    make package_flight -j $NIX_BUILD_CORES
+
+    make package_all_compress
+  '';
+
+  installPhase = ''
+    cp -r ./build/package-linux_20180630-3a866925-dirty/dronin_linux_20180630-3a866925-dirty "$out"
+  '';
+
+  meta = {
+    description = "An autopilot/flight controller firmware for controllers in the OpenPilot/Tau Labs family";
+    longDescription = ''
+      dRonin is an autopilot/flight controller firmware for controllers in the OpenPilot/Tau Labs family.
+      It's aimed at a variety of use cases: acro/racing, autonomous flight, and vehicle research.
+    '';
+    homepage = https://dronin.org;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.expipiplus1 ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/applications/science/robotics/dronin/git-hash.patch b/pkgs/applications/science/robotics/dronin/git-hash.patch
new file mode 100644
index 000000000000..1e4b87b58746
--- /dev/null
+++ b/pkgs/applications/science/robotics/dronin/git-hash.patch
@@ -0,0 +1,15 @@
+diff --git a/make/scripts/version-info.py b/make/scripts/version-info.py
+index eaa60774f..b4465c8bb 100644
+--- a/make/scripts/version-info.py
++++ b/make/scripts/version-info.py
+@@ -462,8 +462,8 @@ string given.
+         ORIGIN = r.origin(),
+         HASH = r.hash(),
+         HASH8 = r.hash(8),
+-        ANCESTOR16 = r.ancestor(16),
+-        ANCESTOR = r.ancestor(),
++        ANCESTOR16 = r.ancestor(16, none = '0' * 16),
++        ANCESTOR = r.ancestor(none = '0' * 40),
+         TAG = r.tag(''),
+         TAG_OR_BRANCH = r.tag(r.branch('unreleased')),
+         TAG_OR_HASH8 = r.tag(r.hash(8, 'untagged')),
diff --git a/pkgs/applications/science/robotics/dronin/qt-version.patch b/pkgs/applications/science/robotics/dronin/qt-version.patch
new file mode 100644
index 000000000000..3845d59db0ed
--- /dev/null
+++ b/pkgs/applications/science/robotics/dronin/qt-version.patch
@@ -0,0 +1,26 @@
+diff --git a/ground/tools.pri b/ground/tools.pri
+index 2dd885da8..0f930cca3 100644
+--- a/ground/tools.pri
++++ b/ground/tools.pri
+@@ -10,7 +10,7 @@ ccache {
+ 
+ DR_QT_MAJOR_VERSION=5
+ DR_QT_MINOR_VERSION=9
+-DR_QT_PATCH_VERSION=2
++DR_QT_PATCH_VERSION=3
+ 
+ # Must match make/tools.mk
+ BREAKPAD = $$TOOLS_DIR/breakpad/20170922
+diff --git a/make/tools.mk b/make/tools.mk
+index 30c56ba9f..1c90d8071 100644
+--- a/make/tools.mk
++++ b/make/tools.mk
+@@ -23,7 +23,7 @@ endif
+ 
+ # Change the Qt version here, format is e.g. 5.8.0, 5.8.0-1 or 5.8.0-beta etc.
+ 
+-QT_VERSION := 5.9.2
++QT_VERSION := 5.9.3
+ QT_MINGW_VERSION := 530
+ 
+ # These bits are not user serviceable
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f1d0cc769e3..b096b54a06c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15666,6 +15666,8 @@ with pkgs;
     inherit (gnome3) gtksourceview;
   };
 
+  dronin = callPackage ../applications/science/robotics/dronin { };
+
   dvb_apps  = callPackage ../applications/video/dvb-apps { };
 
   dvdauthor = callPackage ../applications/video/dvdauthor { };
