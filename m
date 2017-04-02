From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] Add all gcc deps
Date: Sun, 02 Apr 2017 22:23:10 +0000
Message-ID: <24578.patch.27fd94608cc2@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/27fd94608cc2556231069cc51116b5bd3a3222fb
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-frc-linux-gnueabi-eglibc/default.nix  | 52 +++++++++++++++++++
 .../default.nix                               | 30 +++++++++++
 .../default.nix                               | 40 ++++++++++++++
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
 create mode 100644 pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
 create mode 100644 pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix

diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
new file mode 100644
index 000000000000..7c0fc513a106
--- /dev/null
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -0,0 +1,52 @@
+{stdenv, fetchurl, arm-frc-linux-gnueabi-linux-api-headers}:
+
+let
+  _target = "arm-frc-linux-gnueabi";
+  _basever = "2.20-r0.56";
+  srcs = [
+    (fetchurl {
+      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "3b01e811b0ec2f9b65ddb7dc672eb1e37199674a7d089a85ebc41e43e1ae1d8f";
+    })
+    (fetchurl {
+      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6-dev_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "33d36bab1e9de066152818f52c98dee4f2cc883037c1a899e2ea7879d6ceedb1";
+    })
+    (fetchurl {
+      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libcidn1_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "bf0aeae26789ee0b0f96bd070e57f07300a16d6ab401b9816870b0e58bf42e1a";
+    })
+    (fetchurl {
+      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6-thread-db_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "c8988fbb87e6d1dda2d294045f746b11baa9ae41bafd867c2a716350992c7b31";
+    })
+    (fetchurl {
+      url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/libc6-extra-nss_${_basever}_cortexa9-vfpv3.ipk";
+      sha256 = "f477236bdc534ac2d05f68671a3e108782acbfd68ed7e30408d5de2ff50b695f";
+    })
+  ];
+in
+stdenv.mkDerivation rec {
+  version = "2.20";
+  name = "${_target}-eglibc-${version}";
+
+  sourceRoot = ".";
+  inherit srcs;
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  buildInputs = [arm-frc-linux-gnueabi-linux-api-headers];
+
+  unpackCmd = ''
+      ar x $curSrc
+      tar xf data.tar.gz
+  '';
+
+  installPhase = ''
+    mkdir -p $out/usr/${_target}
+    rm -rf lib/eglibc
+    find . \( -name .install -o -name ..install.cmd \) -delete
+    cp -r lib $out/usr/${_target}
+    cp -r usr $out/usr/${_target}
+  '';
+}
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
new file mode 100644
index 000000000000..f83d9168dd18
--- /dev/null
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl}:
+
+let
+  _target = "arm-frc-linux-gnueabi";
+  _basever = "3.16-r0.40";
+  src = fetchurl {
+    url = "http://download.ni.com/ni-linux-rt/feeds/2015/arm/ipk/cortexa9-vfpv3/linux-libc-headers-dev_${_basever}_cortexa9-vfpv3.ipk";
+    sha256 = "099b67fa1a2dea7730b1ec810fc61448b94459e68e9d640b02d095ffdebff2bb";
+  };
+in
+stdenv.mkDerivation rec {
+  version = "3.16";
+  name = "${_target}-linux-api-headers-${version}";
+
+  sourceRoot = ".";
+  inherit src;
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  unpackCmd = ''
+      ar x $curSrc
+      tar xf data.tar.gz
+  '';
+
+  installPhase = ''
+    mkdir -p $out/usr/${_target}/usr
+    find . \( -name .install -o -name ..install.cmd \) -delete
+    cp -r ./* $out/usr/${_target}/usr
+  '';
+}
diff --git a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
new file mode 100644
index 000000000000..56824b0233bc
--- /dev/null
+++ b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
@@ -0,0 +1,40 @@
+{stdenv, fetchurl, glibc, bison}:
+
+stdenv.mkDerivation rec {
+  _target = "arm-frc-linux-gnueabi";
+
+  version = "2.27";
+  name = "${_target}-binutils-${version}";
+
+  src = fetchurl {
+    url = "ftp://ftp.gnu.org/gnu/binutils/binutils-${version}.tar.bz2";
+    sha256 = "369737ce51587f92466041a97ab7d2358c6d9e1b6490b3940eb09fb0a9a6ac88";
+  };
+
+  nativeBuildInputs = [ bison ];
+  buildInputs = [glibc];
+
+  configureFlags = ''
+    --prefix=/usr
+    --target=${_target}
+    --with-pkgversion='GNU-Binutils-for-FRC'
+    --with-sysroot=/usr/${_target}
+    --disable-multilib
+    --disable-nls
+    --enable-lto
+    --disable-libiberty-install
+    --enable-ld
+    --enable-gold=default
+    --enable-plugins
+  '';
+
+  postConfigure = ''
+    make configure-host
+    make
+  '';
+
+  installPhase = ''
+    make DESTDIR=$out install
+    rm -rf $out/usr/share/info
+  '';
+}
