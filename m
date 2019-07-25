From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egalaxtouch: init at 2.5.9321
Date: Thu, 25 Jul 2019 21:14:24 +0000
Message-ID: <65394.patch.e9410f8f59a9@nixpkgs.nixlore.dev>
In-Reply-To: <65394@nixpkgs.nixlore.dev>
References: <65394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65394/commits/e9410f8f59a9237203c01dd18f3da6241bccd15c
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/egalaxtouch/default.nix | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/os-specific/linux/egalaxtouch/default.nix

diff --git a/pkgs/os-specific/linux/egalaxtouch/default.nix b/pkgs/os-specific/linux/egalaxtouch/default.nix
new file mode 100644
index 000000000000..89f23edfdb24
--- /dev/null
+++ b/pkgs/os-specific/linux/egalaxtouch/default.nix
@@ -0,0 +1,85 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, libX11
+, libXext
+, libXi
+, libXrandr
+, libXrender
+, libSM
+, libICE
+, libXfixes
+, libXinerama
+, alsa-lib
+, fontconfig
+, freetype
+, libXcursor
+}:
+
+stdenv.mkDerivation rec {
+  pname = "egalaxtouch";
+  version = "2.5.9321";
+
+  src = fetchurl {
+    url = "https://www.eeti.com/touch_driver/Linux/20201110/eGTouch_v${version}.L-x.tar.gz";
+    sha256 = "sha256:0i2is8ad0y4jx7clh4wyabz4is1k6bx76w90i7ivrqbqhx3iyb67";
+  };
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    libSM
+    libICE
+    libXi
+    libXrender
+    libXrandr
+    libXfixes
+    libXcursor
+    libXinerama
+    freetype
+    fontconfig
+    libXext
+    libX11
+    alsa-lib
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  system = "x86_64-linux";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    rm -rf ./eGTouch_v${version}.L-x/eGTouch32
+    cp -R ./eGTouch_v${version}.L-x/ $out/opt
+    # fix the path in the desktop file
+    substituteInPlace \
+      $out/opt/Rule/eGTouchD.service \
+      --replace /usr/bin/ $out/bin/
+    # symlink the binary to bin/
+    ln -s $out/opt/eGTouch64/eGTouch64withX/eGTouchD $out/bin/eGTouchD
+    ln -s $out/opt/eGTouch64/eGTouch64withX/eGTouchU $out/bin/eGTouchU
+    ln -s $out/opt/eGTouch64/eGTouch64withX/eCalib $out/bin/eCalib
+  '';
+
+  preFixup = ''
+    chmod +x $out/opt/eGTouch64/eGTouch64withX/eGTouchD
+    chmod +x $out/opt/eGTouch64/eGTouch64withX/eGTouchU
+    chmod +x $out/opt/eGTouch64/eGTouch64nonX/eGTouchD
+    chmod +x $out/opt/eGTouch64/eGTouch64withX/eCalib
+  '';
+
+  meta = with lib; {
+    maintainers = with maintainers; [ _0x4A6F ];
+    description = "eGalaxTouch driver for X11";
+    homepage = https://www.eeti.com/drivers_Linux.html;
+    license = licenses.free;
+    platforms = platforms.linux; # Probably, works with other unices as well
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebc57f1ce96c..5d48390cad2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32467,6 +32467,8 @@ in
 
   tomb = callPackage ../os-specific/linux/tomb {};
 
+  egalaxtouch = callPackage ../os-specific/linux/egalaxtouch {};
+
   tomboy = callPackage ../applications/misc/tomboy { };
 
   imatix_gsl = callPackage ../development/tools/imatix_gsl {};
