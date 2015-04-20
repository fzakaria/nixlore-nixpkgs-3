From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pcp: new package
Date: Mon, 20 Apr 2015 22:04:12 +0000
Message-ID: <7492.patch.de03e026af51@nixpkgs.nixlore.dev>
In-Reply-To: <7492@nixpkgs.nixlore.dev>
References: <7492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7492/commits/de03e026af51faf5dfb012dfc9a7ea24db67f51d
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance Co-Pilot (PCP) provides a range of services that may be used
to monitor and manage system performance. These services are distributed
and scalable to accommodate the most complex system configurations and
performance problems.
---
 pkgs/servers/monitoring/pcp/configure.patch | 80 +++++++++++++++++++++
 pkgs/servers/monitoring/pcp/default.nix     | 62 ++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 144 insertions(+)
 create mode 100644 pkgs/servers/monitoring/pcp/configure.patch
 create mode 100644 pkgs/servers/monitoring/pcp/default.nix

diff --git a/pkgs/servers/monitoring/pcp/configure.patch b/pkgs/servers/monitoring/pcp/configure.patch
new file mode 100644
index 000000000000..e1711cf420bf
--- /dev/null
+++ b/pkgs/servers/monitoring/pcp/configure.patch
@@ -0,0 +1,80 @@
+diff --git a/configure b/configure
+index 4d825cf..34431e1 100755
+--- a/configure
++++ b/configure
+@@ -8859,73 +8859,8 @@ else
+ fi
+ 
+ 
+-if test "$cross_compiling" != "yes"; then
+-    { $as_echo "$as_me:${as_lineno-$LINENO}: checking for ps style" >&5
+-$as_echo_n "checking for ps style... " >&6; }
+-    pcp_ps_all_flags=''
+-    if $pcp_ps_prog -ef >conftest.out 2>/dev/null
+-    then
+-	ans=`$awk <conftest.out '
+-NR == 1			{ if ($1 != "UID" && $1 != "USER") exit
+-			  if ($2 != "PID") exit
+-			}
+-# Unix variants
+-$2 == 1 && / init/	{ print "OK"; exit }
+-$2 == 1 && / \/etc\/init/ { print "OK"; exit }
+-# Fedora 9
+-$2 == 1 && / \/sbin\/init/ { print "OK"; exit }
+-# Fedora 15
+-$2 == 1 && / \/bin\/systemd/ { print "OK"; exit }
+-# Fedora 17
+-$2 == 1 && / \/usr\/lib\/systemd\/systemd/ { print "OK"; exit }
+-# Debian sid
+-$2 == 1 && / \/lib\/systemd\/systemd/ { print "OK"; exit }'`
+-	if test "$ans" = OK
+-	then
+-	    pcp_ps_have_bsd=false
+-	    pcp_ps_all_flags=-ef
+-	    { $as_echo "$as_me:${as_lineno-$LINENO}: result: SysV" >&5
+-$as_echo "SysV" >&6; }
+-	fi
+-    fi
+-
+-    if test -z "$pcp_ps_all_flags" && $pcp_ps_prog auxww >conftest.out 2>/dev/null
+-    then
+-	ans=`$awk <conftest.out '
+-NR == 1			{ if ($1 != "UID" && $1 != "USER") exit
+-			  if ($2 != "PID") exit
+-			}
+-$2 == 1 && / init/	{ print "OK"; exit }
+-$2 == 1 && / \/sbin\/init/ { print "OK"; exit }
+-$2 == 1 && / \/sbin\/launchd/ { print "OK"; exit }
+-$2 == 1 && / \/init/	{ print "OK"; exit }'`
+-	if test "$ans" = OK
+-	then
+-	    pcp_ps_have_bsd=true
+-	    pcp_ps_all_flags=auxww
+-	    { $as_echo "$as_me:${as_lineno-$LINENO}: result: BSD" >&5
+-$as_echo "BSD" >&6; }
+-	fi
+-    fi
+-
+-        if $pcp_ps_prog ${pcp_ps_all_flags}w >/dev/null 2>&1
+-    then
+-	if test $target_os != solaris
+-	then
+-	    pcp_ps_all_flags=${pcp_ps_all_flags}w
+-	fi
+-    fi
+-fi
+-
+-if test -z "$pcp_ps_all_flags"
+-then
+-        { $as_echo "$as_me:${as_lineno-$LINENO}: result: unknown" >&5
+-$as_echo "unknown" >&6; }
+-    echo "FATAL ERROR: could not determine how to get the \"all processes with arguments\""
+-    echo "format output from your ps(1)."
+-    rm -rf conftest conftest.*
+-    exit 1
+-fi
++pcp_ps_have_bsd=@PCP_PS_HAVE_BSD@
++pcp_ps_all_flags=@PCP_PS_ALL_FLAGS@
+ 
+ 
+ 
diff --git a/pkgs/servers/monitoring/pcp/default.nix b/pkgs/servers/monitoring/pcp/default.nix
new file mode 100644
index 000000000000..74cd4dec99c6
--- /dev/null
+++ b/pkgs/servers/monitoring/pcp/default.nix
@@ -0,0 +1,62 @@
+{ stdenv, lib, fetchFromGitHub, pkgconfig, which, bison, flex, procps
+, ncurses, python, cyrus_sasl, readline, libmicrohttpd, qt4, libmad, cairo, perl, sysstat
+, rrdtool
+, libpfm, libibumad, libibmad, xdpyinfo, nssTools, nspr, nss
+, npapi_sdk
+, perlPackages
+}:
+
+stdenv.mkDerivation rec {
+  name = "pcp-${version}";
+  version = "3.10.4";
+  src = fetchFromGitHub {
+    owner = "performancecopilot";
+    repo = "pcp";
+    rev = "3.10.4";
+    sha256 = "12wkj19r9jydjzc52q5sx7mgwgvg279wnvf2wmf2s2yqrgzcaqrk";
+  };
+  patches = [
+    ./configure.patch
+  ];
+  postPatch = ''
+    find . -executable -type f -exec sed -i -e 's|/var/tmp/pcp.XXXXXXXXX|/tmp/pcp.XXXXXXXXX|' {}  \;
+    substituteInPlace configure \
+      --replace "@PCP_PS_HAVE_BSD@" false \
+      --replace "@PCP_PS_ALL_FLAGS@" "-efw"
+  '';
+  preConfigure = ''
+    export PCP_DIR=$out
+    export MAKE=$(which make)
+  '';
+  postInstall = ''
+    xtra=`grep '^PCP_BIN' $PCP_DIR/etc/pcp.conf | sed -e 's/.*=//' | paste -s -d :`
+    PATH=$xtra:$PATH
+    export PERL5LIB=$PCP_DIR/usr/lib/perl5:$PCP_DIR/usr/share/perl5:$PERL5LIB
+    # TODO: loop through PMDAs and run `Install`
+  '';
+  buildInputs = [
+    bison flex procps
+    pkgconfig which
+    ncurses python cyrus_sasl readline libmicrohttpd qt4 libmad cairo sysstat
+    libpfm libibumad libibmad xdpyinfo nssTools nspr nss
+    npapi_sdk
+    perl rrdtool
+    perlPackages.ExtUtilsMakeMaker
+    perlPackages.XMLTokeParser
+    perlPackages.TimeHiRes
+    perlPackages.JSON
+    perlPackages.TimeDate
+    perlPackages.SpreadsheetWriteExcel
+    perlPackages.TextCSV_XS
+    perlPackages.SpreadsheetXLSX
+  ];
+  meta = with lib; {
+    description = ''
+      Provides a range of services that may be used to monitor and manage system
+      performance
+    '';
+    homepage    = "http://pcp.io";
+    maintainers = with maintainers; [ cstrahan ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ef6efdc147b..b4df76ec98ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8421,6 +8421,8 @@ let
 
   osrm-backend_luajit = callPackage ../servers/osrm-backend { luabind = luabind_luajit; };
 
+  pcp = callPackage ../servers/monitoring/pcp { };
+
   petidomo = callPackage ../servers/mail/petidomo { };
 
   popa3d = callPackage ../servers/mail/popa3d { };
