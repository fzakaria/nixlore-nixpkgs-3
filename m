From: "yvar192" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] init at 20190820
Date: Sun, 22 Dec 2019 17:04:38 +0000
Message-ID: <76180.patch.8e209a99d055@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/8e209a99d0552f1dc1666019c2e0496d51d96553
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 43 +++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/misc/drivers/xp-pen-g430/default.nix

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
new file mode 100644
index 000000000000..1a3dffa9bca9
--- /dev/null
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchzip, patchelf, libusb1, libX11, libXtst, qt5, libglvnd }:
+stdenv.mkDerivation rec {
+  name = "xp-pen-G430";
+  version = "20190820";
+
+  src = fetchzip {
+    url = "https://download01.xp-pen.com/file/2019/08/Linux%20Beta%20Driver(${version}).zip";
+    sha256 = "091kfqxxj90pdmwncgfl8ldi70pdhwryh3cls30654983m8cgnby";
+  };
+
+  dontConfigure = true;  
+  dontBuild = true;
+
+  installPhase = ''
+    tar -xzf Linux_Pentablet_V1.3.0.0.tar.gz
+    mkdir -p $out/bin
+    cp -r Linux_Pentablet_V1.3.0.0/Pentablet_Driver Linux_Pentablet_V1.3.0.0/config.xml $out/bin
+  '';
+
+  preFixup = let
+    libPath = stdenv.lib.makeLibraryPath [
+      libusb1
+      libX11
+      libXtst
+      qt5.qtbase
+      libglvnd
+      stdenv.cc.cc.lib
+      ];
+  in ''
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${libPath}" \
+      $out/bin/Pentablet_Driver
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://www.xp-pen.com/download-46.html;
+    description = "Driver for the XP-PEN G430 drawing tablet";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = [ Yvar192 ];
+  };
+}
