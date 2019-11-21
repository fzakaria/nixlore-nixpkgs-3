From: "blanky0230" <blanky0230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tuxdeo-keyboard: create package declarations for tuxedo-keyboard driver.
Date: Thu, 21 Nov 2019 22:25:30 +0000
Message-ID: <73885.patch.ed2fbd1eca2d@nixpkgs.nixlore.dev>
In-Reply-To: <73885@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885/commits/ed2fbd1eca2daf2e188043b223e02ae894b56a2b
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firmware/tuxedo-keyboard/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix

diff --git a/pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix
new file mode 100644
index 000000000000..4c049eebf541
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/tuxedo-keyboard/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, kernel, kmod }:
+
+# TODO: look at the other kernel modules packages and see if you find improvements to do
+
+stdenv.mkDerivation rec {
+  name = "tuxedo-keyboard-${kernel.version}-${version}";
+  version = "2019-08-26";
+
+  src = fetchFromGitHub {
+    owner = "tuxedocomputers";
+    repo = "tuxedo-keyboard";
+    rev = "d65e76e84cfd8169591fc2a0a7c9219fa19da1b5";
+    sha256 = "1s48qpwybwh5pwqas2d1v2a7x4r97sm4hr9i4902r1d7h384bv17";
+  };
+  
+
+  unpackPhase = ''
+    mkdir -p $out/build/src
+    cp -r $src/* $out/build
+  '';
+
+  patchPhase = ''
+    export KDIR=hello
+    substituteInPlace Makefile --replace /lib/modules/ "${kernel.dev}/lib/modules/"
+    substituteInPlace Makefile --replace '$(shell uname -r)' "${kernel.modDirVersion}"
+    substituteInPlace Makefile --replace './src' 'src'
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}"
+    cp $out/build/src/tuxedo_keyboard.ko $out/lib/modules/${kernel.modDirVersion}
+    rm -rf $out/build
+  '';
+
+  meta = {
+    description = "Full color keyboard driver for tuxedo computers laptops";
+    homepage = "https://github.com/tuxedocomputers/tuxedo-keyboard/";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.blanky0230 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbcdb3cf4a1e..2933c84782ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16341,6 +16341,8 @@ in
 
     facetimehd = callPackage ../os-specific/linux/facetimehd { };
 
+    tuxedo-keyboard = callPackage ../os-specific/linux/firmware/tuxedo-keyboard { };
+
     jool = callPackage ../os-specific/linux/jool { };
 
     mba6x_bl = callPackage ../os-specific/linux/mba6x_bl { };
