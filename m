From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libspnav: init at 0.2.3
Date: Fri, 15 Jan 2016 11:15:33 +0000
Message-ID: <12402.patch.77cd8ca4b04b@nixpkgs.nixlore.dev>
In-Reply-To: <12402@nixpkgs.nixlore.dev>
References: <12402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12402/commits/77cd8ca4b04b0fbc8cb9cba2be2ab7a26b5e1d61
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libspnav/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/libspnav/default.nix

diff --git a/pkgs/development/libraries/libspnav/default.nix b/pkgs/development/libraries/libspnav/default.nix
new file mode 100644
index 000000000000..b21edcad0229
--- /dev/null
+++ b/pkgs/development/libraries/libspnav/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchurl, libX11, cubeExample ? true, mesa_glu}:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  version = "0.2.3";
+  name = "libspnav-${version}";
+
+  src = fetchurl {
+    url = "http://downloads.sourceforge.net/spacenav/${name}.tar.gz";
+    sha256 = "14qzbzpfdb0dfscj4n0g8h8n71fcmh0ix2c7nhldlpbagyxxgr3s";
+  };
+
+  buildInputs = [ libX11 ] ++ stdenv.lib.optional cubeExample mesa_glu;
+
+  configureFlags = [ "--disable-debug"];
+
+  preInstall = "mkdir -p $out/{lib,include}";
+
+  postInstall = optional cubeExample ''
+    mkdir -p $out/bin
+    cd examples/cube
+    make
+    mv cube $out/bin/libspnav-cube-example
+  '';
+
+  meta = {
+    homepage = "http://spacenav.sourceforge.net/";
+    description = "A free, compatible alternative, to the proprietary 3Dconnexion device driver and SDK, for their 3D input devices (called 'space navigator', 'space pilot', 'space traveller', etc).";
+    license = stdenv.lib.licenses.bsd3;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.flosse ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d52c89d0590..e36e4a64ae37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7363,6 +7363,8 @@ let
 
   libspectre = callPackage ../development/libraries/libspectre { };
 
+  libspnav = callPackage ../development/libraries/libspnav { };
+
   libgsf = callPackage ../development/libraries/libgsf { };
 
   # glibc provides libiconv so systems with glibc don't need to build libiconv
