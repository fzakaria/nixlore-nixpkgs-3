From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] systemd-bootchart: init at 230
Date: Wed, 13 Jul 2016 18:48:59 +0000
Message-ID: <16930.patch.d91d8962e81e@nixpkgs.nixlore.dev>
In-Reply-To: <16930@nixpkgs.nixlore.dev>
References: <16930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16930/commits/d91d8962e81eaffbf7b442db52f6facd861bbcce
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/bootchart.nix | 50 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd/bootchart.nix

diff --git a/pkgs/os-specific/linux/systemd/bootchart.nix b/pkgs/os-specific/linux/systemd/bootchart.nix
new file mode 100644
index 000000000000..b63f63654d11
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/bootchart.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchFromGitHub, autoconf, automake, intltool, pkgconfig, libtool
+, libxslt, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45, systemd }:
+
+assert stdenv.isLinux;
+
+stdenv.mkDerivation rec {
+  version = "230";
+  name = "systemd-bootchart-${version}";
+
+  src = fetchFromGitHub {
+    owner = "systemd";
+    repo = "systemd-bootchart";
+    rev = "v${version}";
+    sha256 = "1dbscx7hsvn6a5rbjfmpskwnp0n2hpwdb8n85gssnlmxas7cw72f";
+  };
+
+  nativeBuildInputs = [
+    autoconf automake intltool pkgconfig libtool libxslt docbook_xsl
+    docbook_xml_dtd_42 docbook_xml_dtd_45
+  ];
+
+  buildInputs = [ systemd ];
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--with-rootprefix=$(out)"
+  ];
+
+  NIX_CFLAGS_COMPILE = [
+    ''-UROOTLIBEXECDIR'' ''-DROOTLIBEXECDIR="/run/current-system/systemd/lib/systemd"''
+    ''-USYSTEMD_BINARY_PATH'' ''-DSYSTEMD_BINARY_PATH="/run/current-system/systemd/lib/systemd/systemd"''
+  ];
+
+  installFlags = [
+    "sysconfdir=$(out)/etc"
+  ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.freedesktop.org/wiki/Software/systemd";
+    description = "Boot performance graphing tool";
+    platforms = platforms.linux;
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d606e24612a..a80c2a38712e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11369,6 +11369,8 @@ in
       udev.lib = libudev.out; # ${systemd.udev.lib}/lib/libudev.*
     };
 
+  systemd-bootchart = callPackage ../os-specific/linux/systemd/bootchart.nix { };
+
   # standalone cryptsetup generator for systemd
   systemd-cryptsetup-generator = callPackage ../os-specific/linux/systemd/cryptsetup-generator.nix { };
 
