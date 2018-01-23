From: =?utf-8?q?Janne_He=C3=9F?= <jannehess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Tue, 23 Jan 2018 16:24:19 +0000
Message-ID: <34194.patch.ea6f8c3458fe@nixpkgs.nixlore.dev>
In-Reply-To: <34194@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194/commits/ea6f8c3458fe92c69941381ac5b8b40a1e1ba9da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this commit updates displaylink, it also refactors the package to
use a FHS env. This is because the binary of displaylink breaks when
modifying the RPATH with patchelf. So a little wrapper is created
around it, running the binary in the chroot
---
 nixos/modules/hardware/video/displaylink.nix  |   2 +-
 .../os-specific/linux/displaylink/default.nix | 105 ++++++++++--------
 2 files changed, 59 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index 669ac849cbad..e144ccda80e9 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -50,7 +50,7 @@ in
       path = [ pkgs.kmod ];
 
       serviceConfig = {
-        ExecStart = "${displaylink}/bin/DisplayLinkManager";
+        ExecStart = "${displaylink}/bin/displayLink";
         Restart = "always";
         RestartSec = 5;
       };
diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index f561a65ea5ca..da628fdc9648 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -1,66 +1,77 @@
-{ stdenv, lib, fetchurl, unzip, utillinux,
-  libusb1, evdi, systemd, makeWrapper, requireFile }:
+{ stdenv, lib, fetchurl, unzip, bash, utillinux,
+  libusb1, evdi, systemd, makeWrapper, requireFile, buildFHSUserEnv, symlinkJoin, writeScriptBin }:
 
 let
   arch =
     if stdenv.system == "x86_64-linux" then "x64"
     else if stdenv.system == "i686-linux" then "x86"
     else throw "Unsupported architecture";
-  bins = "${arch}-ubuntu-1604";
-  libPath = lib.makeLibraryPath [ stdenv.cc.cc utillinux libusb1 evdi ];
+  displaylinkVersion = "4.1.9";
 
-in stdenv.mkDerivation rec {
-  name = "displaylink-${version}";
-  version = "1.3.52";
+  displayLink_unwrapped = stdenv.mkDerivation rec {
+    name = "displaylink-unwrapped-${displaylinkVersion}";
+    version = "${displaylinkVersion}";
 
-  src = requireFile rec {
-    name = "displaylink.zip";
-    sha256 = "0ridpsxcf761vym0nlpq702qa46ynddzci17bjmyax2pph7khr0k";
-    message = ''
-      In order to install the DisplayLink drivers, you must first
-      comply with DisplayLink's EULA and download the binaries and
-      sources from here:
+    src = requireFile rec {
+      name = "displaylink.zip";
+      sha256 = "d762145014df7fea8ca7af12206a077d73d8e7f2259c8dc2ce7e5fb1e69ef9a3";
+      message = ''
+        In order to install the DisplayLink drivers, you must first
+        comply with DisplayLink's EULA and download the binaries and
+        sources from here:
 
-      http://www.displaylink.com/downloads/file?id=744
+        http://www.displaylink.com/downloads/file?id=1087
 
-      Once you have downloaded the file, please use the following
-      commands and re-run the installation:
+        Once you have downloaded the file, please use the following
+        commands and re-run the installation:
 
-      mv \$PWD/"DisplayLink USB Graphics Software for Ubuntu ${version}.zip" \$PWD/${name}
-      nix-prefetch-url file://\$PWD/${name}
-    '';
-  };
+        mv \$PWD/"DisplayLink USB Graphics Software for Ubuntu ${displaylinkVersion}.zip" \$PWD/${name}
+        nix-prefetch-url file://\$PWD/${name}
+      '';
+    };
 
-  nativeBuildInputs = [ unzip makeWrapper ];
+    nativeBuildInputs = [ unzip makeWrapper ];
 
-  buildCommand = ''
-    unzip $src
-    chmod +x displaylink-driver-${version}.run
-    ./displaylink-driver-${version}.run --target . --noexec
+    buildCommand = ''
+      unzip $src
+      chmod +x displaylink-driver-${displaylinkVersion}.run
+      ./displaylink-driver-${displaylinkVersion}.run --target . --noexec
 
-    sed -i "s,/opt/displaylink/udev.sh,$out/lib/udev/displaylink.sh,g" udev-installer.sh
-    ( source udev-installer.sh
-      mkdir -p $out/lib/udev/rules.d
-      main systemd "$out/lib/udev/rules.d/99-displaylink.rules" "$out/lib/udev/displaylink.sh"
-    )
-    sed -i '2iPATH=${systemd}/bin:$PATH' $out/lib/udev/displaylink.sh
+      sed -i "s,/opt/displaylink/udev.sh,$out/lib/udev/displaylink.sh,g" udev-installer.sh
+      ( source udev-installer.sh
+        mkdir -p $out/lib/udev/rules.d
+        main systemd "$out/lib/udev/rules.d/99-displaylink.rules" "$out/lib/udev/displaylink.sh"
+      )
+      sed -i '2iPATH=${systemd}/bin:$PATH' $out/lib/udev/displaylink.sh
 
-    install -Dt $out/lib/displaylink *.spkg
-    install -Dm755 ${bins}/DisplayLinkManager $out/bin/DisplayLinkManager
-    patchelf \
-      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
-      --set-rpath ${libPath} \
-      $out/bin/DisplayLinkManager
-    wrapProgram $out/bin/DisplayLinkManager \
-      --run "cd $out/lib/displaylink"
+      install -Dt $out/lib/displaylink *.spkg
+      install -Dm755 ${arch}-ubuntu-1604/DisplayLinkManager $out/bin/DisplayLinkManager
 
-    fixupPhase
-  '';
+      wrapProgram $out/bin/DisplayLinkManager \
+        --run "cd $out/lib/displaylink"
+
+      fixupPhase
+    '';
 
-  meta = with stdenv.lib; {
-    description = "DisplayLink DL-5xxx, DL-41xx and DL-3x00 Driver for Linux";
-    platforms = [ "x86_64-linux" "i686-linux" ];
-    license = licenses.unfree;
-    homepage = http://www.displaylink.com/;
+    meta = with stdenv.lib; {
+      description = "DisplayLink DL-5xxx, DL-41xx and DL-3x00 Driver for Linux";
+      platforms = [ "x86_64-linux" "i686-linux" ];
+      license = licenses.unfree;
+      homepage = http://www.displaylink.com/;
+    };
   };
+
+  fhsEnv = buildFHSUserEnv {
+    name = "displaylink-fhs-env";
+    targetPkgs = pkgs: with pkgs; [
+      stdenv.cc.libc utillinux libusb1 evdi displayLink_unwrapped
+    ];
+  };
+
+in symlinkJoin {
+  name = "displaylink-${displaylinkVersion}";
+  paths = [
+    displayLink_unwrapped
+    (writeScriptBin "displayLink" "#!${stdenv.shell}\nexec ${fhsEnv}/bin/displaylink-fhs-env ${displayLink_unwrapped}/bin/DisplayLinkManager")
+  ];
 }
