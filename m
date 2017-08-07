From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dRonin: init at 26-06-2017
Date: Mon, 07 Aug 2017 22:53:01 +0000
Message-ID: <28018.patch.efdaeaa9fc64@nixpkgs.nixlore.dev>
In-Reply-To: <28018@nixpkgs.nixlore.dev>
References: <28018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28018/commits/efdaeaa9fc645c948504f071761c40397930e703
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/dronin/default.nix       | 96 +++++++++++++++++++
 .../science/robotics/dronin/git-hash.patch    | 15 +++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/applications/science/robotics/dronin/default.nix
 create mode 100644 pkgs/applications/science/robotics/dronin/git-hash.patch

diff --git a/pkgs/applications/science/robotics/dronin/default.nix b/pkgs/applications/science/robotics/dronin/default.nix
new file mode 100644
index 000000000000..a757e4d06a3c
--- /dev/null
+++ b/pkgs/applications/science/robotics/dronin/default.nix
@@ -0,0 +1,96 @@
+{ stdenv, fetchgit, which, python2, gcc-arm-embedded, git, zip, unzip
+, file, dpkg , fakeroot, breakpad, zlib, libudev, qt58, overrideCC, gcc_multi
+}:
+
+let
+  # The simulator is a 32 bit executable
+  stdenv_multi = overrideCC stdenv gcc_multi;
+
+in
+
+stdenv_multi.mkDerivation rec {
+  name = "dRonin-${version}";
+
+  version = "26-06-2017";
+
+  src = fetchgit {
+    url = "https://github.com/d-ronin/dRonin.git";
+    rev = "595661cb0b3d0bce75828664e3bb84f2445066a6";
+    sha256 = "0fn6jxpp854v7jf55nj3mzz965r8727p1smjkd9gn86sazkdfdhs";
+    leaveDotGit = true;
+  };
+
+  # The build requires the hash of the ancestor for some reason, replace that
+  # with zeros
+  patches = [ ./git-hash.patch ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    which
+    python2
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
+    breakpad
+    zlib
+    libudev
+  ];
+
+  postPatch = ''
+    # The simulator builds as a 32 bit executable, make the 32 bit library and
+    # header available as $NIX_LDFLAGS contains only 64-bit ones.
+    substituteInPlace flight/PiOS/posix/library.mk --replace '-m32' \
+      '-m32 -L${stdenv_multi.cc.libc.out}/lib/32 -I${stdenv_multi.cc.libc.dev}/include'
+  '';
+
+  preBuild = ''
+    mkdir -p tools
+    ln -s ${gcc-arm-embedded} tools/gcc-arm-none-eabi-5_2-2015q4
+
+    mkdir -p tools/breakpad
+    ln -s ${breakpad} tools/breakpad/20170224
+
+    mkdir -p tools/Qt5.8.0/5.8/gcc_64
+    ln -s ${qt58.full}/lib/qt5/* tools/Qt5.8.0/5.8/gcc_64/
+    ln -s ${qt58.full}/bin tools/Qt5.8.0/5.8/gcc_64/bin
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
+    make package_all_compress -j $NIX_BUILD_CORES
+  '';
+
+  installPhase = ''
+    cp -r build/package-linux_*-dirty/dronin_linux_*-dirty "$out"
+    cp -r build/package-linux_*-dirty/rules.udev "$out"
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7224abfeb4fe..8d43239e8821 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15165,6 +15165,8 @@ with pkgs;
 
   qgroundcontrol = libsForQt56.callPackage ../applications/science/robotics/qgroundcontrol { };
 
+  dronin = callPackage ../applications/science/robotics/dronin { };
+
   qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
 
   qmetro = callPackage ../applications/misc/qmetro { };
