From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ntpsec: init at 1.1.7
Date: Wed, 26 Jun 2019 18:02:29 +0000
Message-ID: <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821/commits/34709cb7b7be06b6f9159cf81cc6932b8c8ad285
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ntpsec/default.nix      | 70 +++++++++++++++++++
 .../ntpsec/skip-decodenetnum-tests.patch      | 37 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 109 insertions(+)
 create mode 100644 pkgs/tools/networking/ntpsec/default.nix
 create mode 100644 pkgs/tools/networking/ntpsec/skip-decodenetnum-tests.patch

diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
new file mode 100644
index 000000000000..f3847f836e53
--- /dev/null
+++ b/pkgs/tools/networking/ntpsec/default.nix
@@ -0,0 +1,70 @@
+{ stdenv, lib, fetchurl, 
+  wafHook, pkgconfig, gnum4,
+  asciidoc, libxslt, docbook_xsl,
+  bison, openssl_1_1, libbsd,
+  coreutils, pythonPackages, pps-tools,
+  libcap ? null, libseccomp ? null,
+}:
+
+assert stdenv.isLinux -> libcap != null;
+assert stdenv.isLinux -> libseccomp != null;
+
+let
+  python = pythonPackages.python;
+
+  withSeccomp = stdenv.isLinux && (stdenv.isi686 || stdenv.isx86_64);
+in
+
+stdenv.mkDerivation rec {
+  name = "ntpsec-${version}";
+  version = "1.1.7";
+
+  src = fetchurl {
+    url = "https://ftp.ntpsec.org/pub/releases/ntpsec-${version}.tar.gz";
+    sha256 = "12rrx8d6y52vp0ibiy9plvyn8w8c9cs4mhrv6whwrz1jv473xss8";
+  };
+
+  patches = [
+    ./skip-decodenetnum-tests.patch
+  ];
+
+  preBuild = ''
+    substituteInPlace ./ntpclients/ntpleapfetch \
+      --replace cat ${coreutils}/bin/cat \
+      --replace basename ${coreutils}/bin/basename \
+      --replace chmod ${coreutils}/bin/chmod
+  '';
+
+  wafConfigureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--refclock=all"
+    "--enable-leap-smear"
+    "--python=${python}/bin/python"
+  ]
+    ++ stdenv.lib.optional withSeccomp "--enable-seccomp";
+
+
+  nativeBuildInputs = [ pkgconfig wafHook gnum4
+    asciidoc docbook_xsl libxslt
+    python pythonPackages.wrapPython
+  ];
+
+  buildInputs = [ libbsd bison openssl_1_1 python ]
+    ++ lib.optional withSeccomp libseccomp
+    ++ lib.optionals stdenv.isLinux [ pps-tools libcap ];
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  hardeningEnable = [ "pie" ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.ntpsec.org/";
+    description = "A secure, hardened, and improved implementation of Network Time Protocol derived from NTP Classic";
+    license = with licenses; [ cc-by-40 bsd2 bsd3 mit ntp ];
+    maintainers = [ maintainers.georgyo ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/networking/ntpsec/skip-decodenetnum-tests.patch b/pkgs/tools/networking/ntpsec/skip-decodenetnum-tests.patch
new file mode 100644
index 000000000000..2d6a16ace3d9
--- /dev/null
+++ b/pkgs/tools/networking/ntpsec/skip-decodenetnum-tests.patch
@@ -0,0 +1,37 @@
+From c3707ef882cbb52a26db4b7d2e677a728b370773 Mon Sep 17 00:00:00 2001
+From: George Shammas <george@shamm.as>
+Date: Fri, 22 Feb 2019 19:28:51 -0500
+Subject: [PATCH] skip decodenetnum tests
+
+---
+ tests/common/tests_main.c | 1 -
+ tests/wscript             | 1 -
+ 2 files changed, 2 deletions(-)
+
+diff --git a/tests/common/tests_main.c b/tests/common/tests_main.c
+index 3f4da1d7e..02d33c16e 100644
+--- a/tests/common/tests_main.c
++++ b/tests/common/tests_main.c
+@@ -43,7 +43,6 @@ static void RunAllTests(void)
+ 	RUN_TEST_GROUP(calendar);
+ 	RUN_TEST_GROUP(clocktime);
+ 	RUN_TEST_GROUP(endian);
+-	RUN_TEST_GROUP(decodenetnum);
+ 	RUN_TEST_GROUP(dolfptoa);
+ 	RUN_TEST_GROUP(hextolfp);
+ 	RUN_TEST_GROUP(lfpfunc);
+diff --git a/tests/wscript b/tests/wscript
+index 8f46ef9a3..726da9568 100644
+--- a/tests/wscript
++++ b/tests/wscript
+@@ -38,7 +38,6 @@ def build(ctx):
+         "libntp/ntp_endian.c",
+         "libntp/ntp_random.c",
+         "libntp/clocktime.c",
+-        "libntp/decodenetnum.c",
+         "libntp/dolfptoa.c",
+         "libntp/hextolfp.c",
+         "libntp/lfpfunc.c",
+-- 
+2.19.2
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f32a817376a1..9f9a496df2d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5115,6 +5115,8 @@ in
     libcap = if stdenv.isLinux then libcap else null;
   };
 
+  ntpsec = callPackage ../tools/networking/ntpsec { };
+
   numdiff = callPackage ../tools/text/numdiff { };
 
   numlockx = callPackage ../tools/X11/numlockx { };
