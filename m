From: "michael bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgt: init at 1.0.60
Date: Thu, 24 Sep 2015 19:44:16 +0000
Message-ID: <10045.patch.866e3932c749@nixpkgs.nixlore.dev>
In-Reply-To: <10045@nixpkgs.nixlore.dev>
References: <10045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10045/commits/866e3932c74962402f19053883f436ffad1c9a8a
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tgt/default.nix | 37 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/networking/tgt/default.nix

diff --git a/pkgs/tools/networking/tgt/default.nix b/pkgs/tools/networking/tgt/default.nix
new file mode 100644
index 000000000000..b5acdce800a0
--- /dev/null
+++ b/pkgs/tools/networking/tgt/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, libxslt, libaio, systemd, perl, perlPackages }:
+
+let
+  version = "1.0.60";
+in stdenv.mkDerivation rec {
+  name = "tgt-${version}";
+  src = fetchFromGitHub {
+    owner = "fujita";
+    repo = "tgt";
+    rev = "ab51727a361bf296b1c2036375b5e45479059921";
+    sha256 = "1bf8rn3mavjrzkp5k23akqn5ilw43g8mpfr68z1bi8s9lr2gkf37";
+  };
+
+  buildInputs = [ libxslt systemd libaio ];
+
+  DESTDIR = "$(out)";
+  PREFIX = "/";
+  SD_NOTIFY="1";
+
+  preConfigure = ''
+    sed -i 's|/usr/bin/||' doc/Makefile
+    sed -i 's|/usr/include/libaio.h|${libaio}/include/libaio.h|' usr/Makefile
+    sed -i 's|/usr/include/sys/|${stdenv.glibc}/include/sys/|' usr/Makefile
+    sed -i 's|/usr/include/linux/|${stdenv.glibc}/include/linux/|' usr/Makefile
+  '';
+
+  postInstall = ''
+    sed -i 's|#!/usr/bin/perl|#! ${perl}/bin/perl -I${perlPackages.ConfigGeneral}/${perl.libPrefix}|' $out/sbin/tgt-admin
+  '';
+
+  enableParallelBuilding = true;
+  meta = {
+    description = "iSCSI Target daemon with rdma support";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0607bc278519..2937bcf2ccc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9580,6 +9580,8 @@ let
 
   openiscsi = callPackage ../os-specific/linux/open-iscsi { };
 
+  tgt = callPackage ../tools/networking/tgt { };
+
   # -- Linux kernel expressions ------------------------------------------------
 
   linuxHeaders = linuxHeaders_3_12;
