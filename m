From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cnijfilter-common: add generic build method for Canon printer drivers
Date: Wed, 06 May 2020 11:36:05 +0000
Message-ID: <87083.patch.43e552a7d9d1@nixpkgs.nixlore.dev>
In-Reply-To: <87083@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083/commits/43e552a7d9d16a9d0e5fc2112f663df423632648
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drivers/cnijfilter-common/default.nix     |  48 ++++
 .../cups/drivers/cnijfilter-common/ecnij.sh   | 201 ++++++++++++++
 .../drivers/cnijfilter-common/generic.nix     |  65 +++++
 ...nijfilter-2.60-1-canonip4200.ppd.patch.bz2 | Bin 0 -> 2265 bytes
 .../cnijfilter-2.60-1-png_jmpbuf-fix.patch    |  11 +
 .../cnijfilter-2.60-1-pstocanonij.patch       |  19 ++
 .../cnijfilter-2.70-1-png_jmpbuf-fix.patch    |  12 +
 .../patches/cnijfilter-2.70-4-libxml2.patch   |  20 ++
 .../patches/cnijfilter-2.70-4-ppd.patch       |  20 ++
 .../cnijfilter-2.80-1-libexec-backend.patch   |  10 +
 .../cnijfilter-3.00-1-libexec-backend.patch   |  10 +
 .../patches/cnijfilter-3.00-6-cups-1.6.patch  | 200 ++++++++++++++
 .../patches/cnijfilter-3.10-1-libdl.patch     |  11 +
 .../patches/cnijfilter-3.20-1-libdl.patch     |  11 +
 .../patches/cnijfilter-3.20-4-libpng15.patch  |  32 +++
 .../patches/cnijfilter-3.20-4-ppd.patch       |  20 ++
 .../patches/cnijfilter-3.40-4-libpng15.patch  |  22 ++
 .../patches/cnijfilter-3.70-1-libdl.patch     |  11 +
 .../cnijfilter-3.70-1-libexec-backend.patch   |  21 ++
 .../cnijfilter-3.70-1-libexec-cups.patch      |   9 +
 .../cnijfilter-3.70-5-abi_x86_32.patch        |  75 +++++
 .../patches/cnijfilter-3.70-6-cups-1.6.patch  | 260 ++++++++++++++++++
 .../patches/cnijfilter-3.70-6-headers.patch   |  11 +
 .../patches/cnijfilter-3.80-1-cups-1.6.patch  |  62 +++++
 .../cnijfilter-3.80-5-abi_x86_32.patch        |  75 +++++
 .../patches/cnijfilter-3.80-6-cups-1.6.patch  |  87 ++++++
 .../patches/cnijfilter-3.80-6-headers.patch   |  70 +++++
 .../patches/cnijfilter-3.90-6-headers.patch   |  69 +++++
 .../cnijfilter-4.00-1-libexec-backend.patch   |  10 +
 .../cnijfilter-4.00-1-libexec-cups.patch      |   9 +
 .../patches/cnijfilter-4.00-4-ppd.patch       |  10 +
 .../cnijfilter-4.00-5-abi_x86_32.patch        |  45 +++
 .../patches/cnijfilter-4.00-6-headers.patch   |  11 +
 pkgs/top-level/all-packages.nix               |   2 +
 34 files changed, 1549 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/default.nix
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/generic.nix
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch.bz2
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-libxml2.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-ppd.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.80-1-libexec-backend.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-1-libexec-backend.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.10-1-libdl.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-1-libdl.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-libpng15.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-ppd.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.40-4-libpng15.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-backend.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-cups.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-cups-1.6.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-headers.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-1-cups-1.6.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-5-abi_x86_32.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-cups-1.6.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-headers.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.90-6-headers.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch

diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/default.nix b/pkgs/misc/cups/drivers/cnijfilter-common/default.nix
new file mode 100644
index 000000000000..964fa4f6f223
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/default.nix
@@ -0,0 +1,48 @@
+# Based on: https://github.com/tokiclover/bar-overlay/tree/ddd118f571a63160c0517e7108aefcbba79d969e/net-print/cnijfilter
+
+{
+  stdenv,
+  fetchurl,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  glib,
+  gtk2,
+  popt,
+  libxml2
+}:
+let
+  mkDriverPackage = import ./generic.nix
+    { inherit stdenv autoconf automake libtool glib; };
+in {
+  cnijfilter_3_80 = mkDriverPackage [
+    { id = "401"; model = "mp230"; }
+    { id = "402"; model = "mg2200"; }
+    { id = "403"; model = "e510"; }
+    { id = "404"; model = "mg3200"; }
+    { id = "405"; model = "mg4200"; }
+    { id = "406"; model = "ip7200"; }
+    { id = "407"; model = "mg5400"; }
+    { id = "408"; model = "mg6300"; }
+  ] {
+    version = "3.80";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/3/0100004693/01/cnijfilter-source-3.80-1.tar.gz";
+      sha256 = "1ac6n2lm6bw2xq13zpbg33n8npj512m33z78br31j7qr327l0vcb";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.20-4-libpng15.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.80-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.80-6-cups-1.6.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ gtk2 pkg-config popt libxml2 ];
+  };
+}
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh b/pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh
new file mode 100644
index 000000000000..5b5590fadae1
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh
@@ -0,0 +1,201 @@
+# Based on: https://github.com/tokiclover/bar-overlay/blob/ddd118f571a63160c0517e7108aefcbba79d969e/eclass/ecnij.eclass
+# With the following license:
+# Copyright 1999-2015 Gentoo Foundation
+# Distributed under the terms of the GNU General Public License v2
+# Original author: tokiclover <tokiclover@gmail.com>
+
+# Set up environment
+PV=$version
+D=$out
+ED=$out
+die() { echo "$*" 1>&2 ; exit 1; }
+
+# Internal wrapper to handle subdir phase {prepare,config,compilation...}
+dir_src_command()
+{
+	(( $# < 1 )) && die "Invalid number of argument"
+
+	for dir in "${DIRS[@]}"; do
+		echo $dir
+		pushd ${dir} || die
+		case "${1}" in
+			(autoreconf)
+			[[ -d po ]] && echo "no" | glib-gettextize --force --copy
+			[[ ! -e configure.in ]] && [[ -e configures/configure.in.new ]] &&
+				mv -f configures/configure.in.new configure.in
+			"${@}"
+			;;
+			(./configure)
+			case ${dir} in
+				(backendnet|cnijnpr|lgmon2)
+					myconfargs=(
+						"--enable-progpath=$out/bin"
+						"--enable-libpath=$out/lib/cnijlib"
+						"${myconfargs[@]}"
+					)
+				;;
+				(backend|cngpiji*|cnijbe|lgmon|pstocanonij)
+					myconfargs=(
+						"--enable-progpath=$out/bin"
+						"${myconfargs[@]}"
+					)
+				;;
+			esac
+			"${@}" "${myconfargs[@]}"
+			;;
+			(*)
+			echo "RUNNING: " "${@}"
+			"${@}"
+			;;
+		esac
+		popd || die
+	done
+}
+
+ecnij_pkg_setup()
+{
+	CNIJFILTER_SRC+=( libs pstocanonij )
+	PRINTER_SRC+=( cnijfilter )
+	CNIJFILTER_SRC+=( backend )
+	CNIJFILTER_SRC+=( backendnet )
+	(( ${PV:0:1} >= 3 )) || ( (( ${PV:0:1} == 2 )) && (( ${PV:2:2} >= 80 )) ) &&
+		CNIJFILTER_SRC+=( backend )
+	CNIJFILTER_SRC+=( cngpij )
+	if (( ${PV:0:1} == 4 )); then
+		PRINTER_SRC+=( lgmon2 )
+		PRINTER_SRC+=( cnijnpr )
+	else
+		PRINTER_SRC+=( lgmon cngpijmon )
+		PRINTER_SRC+=( cngpijmon/cnijnpr )
+	fi
+
+	if (( ${PV:0:1} == 4 )); then
+		CNIJFILTER_SRC+=( cngpijmnt )
+	elif (( ${PV:0:1} == 3 )) && (( ${PV:2:2} >= 80 )); then
+		CNIJFILTER_SRC+=( cngpijmnt maintenance )
+	else
+		PRINTER_SRC+=( printui )
+	fi
+
+	if (( ${PV:0:1} == 4 )); then
+		PRINTER_SRC=( bscc2sts "${PRINTER_SRC[@]}" )
+		CNIJFILTER_SRC=( cmdtocanonij "${CNIJFILTER_SRC[@]}" cnijbe )
+	fi
+}
+
+ecnij_src_unpack()
+{
+	debug-print-function ${FUNCNAME} "${@}"
+
+	default
+	mv ${PN}-* ${P} || die "Failed to unpack"
+	cd "${S}"
+}
+
+ecnij_src_prepare()
+{
+	local -a DIRS
+
+	DIRS=("${CNIJFILTER_SRC[@]}")
+	dir_src_command "autoreconf" -i
+
+	local p pr prid
+	for (( p=0; p<${#PRINTER_ID[@]}; p++ )); do
+		pr=${PRINTER_MODEL[$p]} prid=${PRINTER_ID[$p]}
+		mkdir ${pr} || die
+		cp -a ${prid} "${PRINTER_SRC[@]}" ${pr} || die "Failed to copy source files"
+		pushd ${pr} || die
+		[[ -d ../com ]] && ln -s {../,}com
+		DIRS=("${PRINTER_SRC[@]}")
+		dir_src_command "autoreconf" -i
+		popd
+	done
+}
+
+ecnij_src_configure()
+{
+	local -a DIRS
+
+	DIRS=("${CNIJFILTER_SRC[@]}")
+	dir_src_command "./configure" "--prefix=/"
+
+	local p pr prid
+	for (( p=0; p<${#PRINTER_ID[@]}; p++ )); do
+		pr=${PRINTER_MODEL[$p]} prid=${PRINTER_ID[$p]}
+		pushd ${pr} || die
+		DIRS=("${PRINTER_SRC[@]}")
+		dir_src_command "./configure" "--program-suffix=${pr}" "--prefix=/"
+		popd
+	done
+}
+
+# @FUNCTION: ecnij_src_compile
+# @DESCRIPTION:
+# The base exported src_compile() function
+ecnij_src_compile() {
+	local -a DIRS
+
+	local p pr prid
+	for (( p=0; p<${#PRINTER_ID[@]}; p++ )); do
+		pr=${PRINTER_MODEL[$p]} prid=${PRINTER_ID[$p]}
+		pushd ${pr} || die
+		DIRS=("${PRINTER_SRC[@]}")
+		dir_src_command "make"
+		popd
+	done
+
+	DIRS=("${CNIJFILTER_SRC[@]}")
+	dir_src_command "make"
+}
+
+ecnij_src_install()
+{
+	local -a DIRS
+
+	DIRS=("${CNIJFILTER_SRC[@]}")
+	dir_src_command "make" "DESTDIR=\"${D}\"" "install"
+
+	for (( p=0; p<${#PRINTER_ID[@]}; p++ )); do
+		pr=${PRINTER_MODEL[$p]} prid=${PRINTER_ID[$p]}
+		pushd ${pr} || die
+		DIRS=("${PRINTER_SRC[@]}")
+		dir_src_command "make" "DESTDIR=\"${D}\"" "install"
+		popd
+		
+		pushd ${prid}/libs_bin${abi_lib} || die
+		for lib in lib*.so; do
+			[[ -L ${lib} ]] && continue ||
+			rm ${lib} && ln -s ${lib}.[0-9]* ${lib}
+		done
+		popd
+
+		mkdir -p $out/lib $out/bin $out/share/cups/model
+		install ${prid}/libs_bin${abi_lib}/*.so* $out/lib
+		install ${prid}/database/* -m 0755 $out/bin
+		install ppd/canon${pr}.ppd $out/share/cups/model
+	done
+
+	pushd com/libs_bin${abi_lib} || die
+	for lib in lib*.so; do
+		[[ -L ${lib} ]] && continue ||
+		rm ${lib} && ln -s ${lib}.[0-9]* ${lib}
+	done
+	popd
+
+	install com/libs_bin${abi_lib}/*.so* $out/lib
+	mkdir -p $out/lib/cnijlib
+	install -m555 com/ini/cnnet.ini $out/lib/cnijlib
+
+	if (( ${PV:0:1} == 4 )); then
+		mkdir -p "${ED}"/share/${PN} || die
+		mv "${ED}"/share/{cmdtocanonij,${PN}} || die
+	fi
+}
+
+ecnij_pkg_postinst()
+{
+	# XXX: set up ppd files to use newer CUPS backends
+	if (( ${PV:0:1} < 3 )) || ( (( ${PV:0:1} == 3 )) && (( ${PV:2:1} == 0 )) ); then
+		use cups || sed 's,cnij_usb,cnijusb,g' -i "${ED}"/share/cups/model/canon*.ppd
+	fi
+}
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix b/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix
new file mode 100644
index 000000000000..79078fbe2d8d
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix
@@ -0,0 +1,65 @@
+# Based on: https://github.com/tokiclover/bar-overlay/blob/ddd118f571a63160c0517e7108aefcbba79d969e/eclass/ecnij.eclass
+# With the following license:
+# Copyright 1999-2015 Gentoo Foundation
+# Distributed under the terms of the GNU General Public License v2
+# Original author: tokiclover <tokiclover@gmail.com>
+
+{
+  stdenv,
+  autoconf,
+  automake,
+  libtool,
+  glib,
+}:
+printers: { version, src, ... }@args:
+stdenv.mkDerivation ({
+  pname = "cnijfilter";
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    glib.dev
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+    source ${./ecnij.sh}
+    PRINTER_ID=(${stdenv.lib.escapeShellArgs (map (printer: printer.id) printers)})
+    PRINTER_MODEL=(${stdenv.lib.escapeShellArgs (map (printer: printer.model) printers)})
+    ecnij_pkg_setup
+    ecnij_src_prepare
+    ecnij_src_configure
+    runHook postConfigure
+  '';
+
+  abi_lib =
+    if stdenv.targetPlatform.isx86_64 then "64"
+      else if stdenv.isx86_32 then "32"
+      else throw "Unsupported target!";
+
+  # TODO: for development, remove later
+  shellHook = ''
+    export out=/tmp/canon-install
+    source ${./ecnij.sh}
+    PRINTER_ID=(${stdenv.lib.escapeShellArgs (map (printer: printer.id) printers)})
+    PRINTER_MODEL=(${stdenv.lib.escapeShellArgs (map (printer: printer.model) printers)})
+    ecnij_pkg_setup
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    ecnij_src_compile
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ecnij_src_install
+    ecnij_pkg_postinst
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit printers;
+  };
+} // args)
\ No newline at end of file
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch.bz2 b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch.bz2
new file mode 100644
index 0000000000000000000000000000000000000000..a5bb1a080f7afd3867f78b4bbc9f46d53f13cf6b
GIT binary patch
literal 2265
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

literal 0
HcmV?d00001

diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch
new file mode 100644
index 000000000000..896201dd17b4
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch
@@ -0,0 +1,11 @@
+--- cnijfilter/src/bjfimage.c	2016-11-13 13:02:19.551827947 +0100
++++ cnijfilter/src/bjfimage.c	2016-11-13 13:03:16.602826925 +0100
+@@ -1575,7 +1575,7 @@
+ 		goto onErr;
+ 	}
+ 
+-	if (setjmp (png_ptr->jmpbuf))
++	if (setjmp (png_jmpbuf(png_ptr)))
+ 	{
+ 		png_destroy_read_struct(&png_ptr, &info_ptr, (png_infopp)NULL);
+ 		goto onErr;
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch
new file mode 100644
index 000000000000..04bd316964cc
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch
@@ -0,0 +1,19 @@
+--- pstocanonij/filter/pstocanonij.c	2006-03-06 09:47:40.000000000 +0100
++++ pstocanonij/filter/pstocanonij.c	2006-08-29 09:01:56.000000000 +0200
+@@ -701,13 +701,14 @@
+ 			}
+ 			else
+ 			{
+-				to_lower_except_size_X(choice);
+-
+ 				if( !strcmp(p_table->ppd_key, "PageSize")
+ 				 && is_borderless(choice) )
+ 				{
+ 					param_list_add(&p_list, "--borderless", "", 1);
+ 				}
++
++				to_lower_except_size_X(choice);
++
+ 				param_list_add(&p_list, p_table->opt_key,
+ 					choice, strlen(choice) + 1);
+ 			}
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
new file mode 100644
index 000000000000..f7e7f37b3d34
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
@@ -0,0 +1,12 @@
+--- cnijfilter/src/bjfimage.c	2006-10-30 18:48:59.000000000 -0600
++++ cnijfilter/src/bjfimage.c	2011-11-01 09:46:06.000000000 -0500
+@@ -1575,7 +1575,7 @@
+ 		goto onErr;
+ 	}
+ 
+-	if (setjmp (png_p->jmpbuf))
++	if (setjmp (png_jmpbuf(png_p)))
+ 	{
+ 		png_destroy_read_struct(&png_p, &info_p, (png_infopp)NULL);
+ 		goto onErr;
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-libxml2.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-libxml2.patch
new file mode 100644
index 000000000000..a87157749fbe
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-libxml2.patch
@@ -0,0 +1,20 @@
+--- a/cngpijmon/src/Makefile.am	2014-08-05 10:05:49.291986423 +0200
++++ b/cngpijmon/src/Makefile.am	2014-08-05 10:06:25.036986159 +0200
+@@ -19,5 +19,5 @@
+ 	interface.c interface.h support.c support.h 
+ 
+ 
+-cngpijmon_LDADD = @GTK_LIBS@ $(INTLLIBS) -lxml -lcups 
++cngpijmon_LDADD = @GTK_LIBS@ $(INTLLIBS) -lxml2 -lcups 
+ 
+--- a/printui/src/Makefile.am	2014-08-05 10:06:14.706986235 +0200
++++ b/printui/src/Makefile.am	2014-08-05 10:06:25.037986159 +0200
+@@ -41,7 +41,7 @@
+ #printui_CFLAGS = -O2 -Wall
+ printui_CFLAGS = -O2 -Wall @UI_DFLAGS@
+ 
+-printui_LDADD = @GTK_LIBS@ -lxml -lpopt \
++printui_LDADD = @GTK_LIBS@ -lxml2 -lpopt \
+   -lcnbpcnclui@CNCL_LIB_ID@ -lcnbpcmcm@CNCL_LIB_ID@
+ 
+ printui_LDFLAGS = -L../../@CNCL_LIB_ID@/libs_bin
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-ppd.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-ppd.patch
new file mode 100644
index 000000000000..e125e5609efa
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-4-ppd.patch
@@ -0,0 +1,20 @@
+--- a/cngpijmon/src/bjcupsmon_cups.c	2012-05-30 19:47:19.477715597 +0200
++++ b/cngpijmon/src/bjcupsmon_cups.c	2012-05-30 19:47:31.619563803 +0200
+@@ -21,6 +21,7 @@
+ /*** Includes ***/
+ #include <cups/cups.h>
+ #include <cups/language.h>
++#include <cups/ppd.h>
+ #include <sys/types.h>
+ #include <unistd.h>
+ #include <pwd.h>
+--- a/cngpijmon/backend/cnij_backend_common.c	2012-05-30 19:46:17.798486696 +0200
++++ b/cngpijmon/backend/cnij_backend_common.c	2012-05-30 19:46:35.566264567 +0200
+@@ -34,6 +34,7 @@
+ // CUPS Header
+ #include <cups/cups.h>
+ #include <cups/ipp.h>
++#include <cups/ppd.h>
+ 
+ // Header file for CANON
+ #include "cnij_backend_common.h"
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.80-1-libexec-backend.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.80-1-libexec-backend.patch
new file mode 100644
index 000000000000..0a619f8c7c92
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.80-1-libexec-backend.patch
@@ -0,0 +1,10 @@
+--- a/backend/src/Makefile.am	2014-08-05 17:01:54.296802242 +0200
++++ b/backend/src/Makefile.am	2014-08-05 17:02:46.409801857 +0200
+@@ -1,6 +1,6 @@
+ ## Process this file with automake to produce Makefile.in
+ 
+-backend_bindir = /usr/lib/cups/backend
++backend_bindir = /usr/libexec/cups/backend
+ backend_bin_PROGRAMS = cnij_usb
+ transform = 
+ 
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-1-libexec-backend.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-1-libexec-backend.patch
new file mode 100644
index 000000000000..ed1096872680
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-1-libexec-backend.patch
@@ -0,0 +1,10 @@
+--- a/backend/src/Makefile.am	2014-08-05 16:46:00.552809278 +0200
++++ b/backend/src/Makefile.am	2014-08-05 16:46:33.662809034 +0200
+@@ -1,6 +1,6 @@
+ ## Process this file with automake to produce Makefile.in
+ 
+-backend_bindir = /usr/lib/cups/backend
++backend_bindir = /usr/libexec/cups/backend
+ backend_bin_PROGRAMS = cnijusb
+ transform = 
+ 
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch
new file mode 100644
index 000000000000..5134db296097
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch
@@ -0,0 +1,200 @@
+--- cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:24:56.544741952 +0100
++++ cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:30:31.112735961 +0100
+@@ -214,8 +215,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = IPP_GET_PRINTER_ATTRIBUTES;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, IPP_GET_PRINTER_ATTRIBUTES);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();			// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19 
+ 				
+@@ -224,12 +225,12 @@
+ 		ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, pURI);
+ 
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				retVal = ID_ERR_CUPS_API_FAILED;
+ 			}
+ 			else {
+ 				if ((pAttribute = ippFindAttribute(pResponse, "printer-state", IPP_TAG_ENUM)) != NULL) {
+-					printerState = (ipp_state_t)pAttribute->values[0].integer;
++					printerState = ippGetInteger(pAttribute, 0);
+ 				}
+ 			}
+ 			
+@@ -287,8 +288,8 @@
+ 		else {
+ 			pRequest = ippNew();
+ 			
+-			pRequest->request.op.operation_id = IPP_GET_PRINTER_ATTRIBUTES;
+-			pRequest->request.op.request_id   = 1;
++			ippSetOperation(pRequest, IPP_GET_PRINTER_ATTRIBUTES);
++			ippSetRequestId(pRequest, 1);
+ 			
+ 			pLanguage = bjcupsLangDefault();		// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 			
+@@ -297,7 +298,7 @@
+ 			ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, printerURI);
+ 			
+ 			if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-				if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++				if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 					retVal = ID_ERR_CUPS_API_FAILED;
+ 				}
+ 				else {
+@@ -309,7 +310,7 @@
+ 					//}
+ 					pAttribute = ippFindAttribute(pResponse, "printer-state-message", IPP_TAG_TEXT);
+ 					if (pAttribute != NULL) {
+-						strncpy(pStatus, pAttribute->values[0].string.text, bufSize);
++						strncpy(pStatus, ippGetString(pAttribute, 0, NULL), bufSize);
+ 					}
+ 				}
+ 				ippDelete(pResponse);
+@@ -368,8 +369,8 @@
+ 			else {
+ 				pRequest = ippNew();
+ 				
+-				pRequest->request.op.operation_id = IPP_CANCEL_JOB;
+-				pRequest->request.op.request_id   = 1;
++				ippSetOperation(pRequest, IPP_CANCEL_JOB);
++				ippSetRequestId(pRequest, 1);
+ 				
+ 				pLanguage = bjcupsLangDefault();		// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 				
+@@ -380,7 +381,7 @@
+ 				ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_NAME, "requesting-user-name", NULL, cupsUser());
+ 				
+ 				if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/jobs/")) != NULL) {
+-					if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++					if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 						retVal = ID_ERR_CUPS_API_FAILED;
+ 					}
+ 					ippDelete(pResponse);
+@@ -443,8 +444,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = IPP_GET_JOBS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, IPP_GET_JOBS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -455,31 +456,31 @@
+ 		ippAddStrings(pRequest, IPP_TAG_OPERATION, IPP_TAG_KEYWORD, "requested-attributes",(int)(sizeof(jobattrs) / sizeof(jobattrs[0])), NULL, jobattrs);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				retVal = ID_ERR_CUPS_API_FAILED;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_JOB) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_JOB) {
+-						if (strcmp(pAttribute->name, "job-id") == 0 && pAttribute->value_tag == IPP_TAG_INTEGER) {
+-							jobID = pAttribute->values[0].integer;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_JOB) {
++						if (strcmp(ippGetName(pAttribute), "job-id") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_INTEGER) {
++							jobID = ippGetInteger(pAttribute, 0);
+ 						}
+-						if (strcmp(pAttribute->name, "job-state") == 0 && pAttribute->value_tag == IPP_TAG_ENUM) {
+-							jobState = (ipp_jstate_t)pAttribute->values[0].integer;
++						if (strcmp(ippGetName(pAttribute), "job-state") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_ENUM) {
++							jobState = (ipp_jstate_t)ippGetInteger(pAttribute, 0);
+ 						}
+-						if (strcmp(pAttribute->name, "job-originating-user-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pJobUserName = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "job-originating-user-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pJobUserName = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (jobState == IPP_JOB_PROCESSING) {
+ 						if (pJobUserName != NULL) {
+@@ -496,7 +497,7 @@
+ 					}
+ 
+ 					if (pAttribute != NULL)
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+ 			
+@@ -554,8 +555,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = CUPS_GET_PRINTERS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, CUPS_GET_PRINTERS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -564,28 +565,28 @@
+ 		ippAddStrings(pRequest, IPP_TAG_OPERATION, IPP_TAG_KEYWORD, "requested-attributes", sizeof(attributes) / sizeof(attributes[0]), NULL, attributes);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				retVal = ID_ERR_CUPS_API_FAILED;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_PRINTER) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_PRINTER) {
+-						if (strcmp(pAttribute->name, "printer-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pPrinter = pAttribute->values[0].string.text;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_PRINTER) {
++						if (strcmp(ippGetName(pAttribute), "printer-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pPrinter = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						if (strcmp(pAttribute->name, "printer-uri-supported") == 0 && pAttribute->value_tag == IPP_TAG_URI) {
+-							pUri = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "device-uri") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_URI) {
++							pURI = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					
+ 					// Tora 020418: Compare two printer names ignoring the character case.
+@@ -602,7 +603,7 @@
+ 					}
+ 
+ 					if (pAttribute != NULL)
+-						 pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+ 			
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.10-1-libdl.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.10-1-libdl.patch
new file mode 100644
index 000000000000..32411bdac461
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.10-1-libdl.patch
@@ -0,0 +1,11 @@
+--- a/cngpijmon/cnijnpr/cnijnpr/Makefile.am	2014-08-05 10:25:42.657977618 +0200
++++ b/cngpijmon/cnijnpr/cnijnpr/Makefile.am	2014-08-05 10:26:10.558977413 +0200
+@@ -3,7 +3,7 @@
+ cnijnpr_SOURCES=\
+ 	cnijnpr.c
+ 
+-cnijnpr_LDADD = -lcnnet
++cnijnpr_LDADD = -lcnnet -ldl
+ cnijnpr_LDFLAGS = -L../../../com/libs_bin
+ 
+ #AM_CFLAGS= -O2 -Wall
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-1-libdl.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-1-libdl.patch
new file mode 100644
index 000000000000..5b005e6f0d8c
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-1-libdl.patch
@@ -0,0 +1,11 @@
+--- a/cngpijmon/cnijnpr/cnijnpr/Makefile.am	2015-04-15 21:38:21.633948632 +0200
++++ b/cngpijmon/cnijnpr/cnijnpr/Makefile.am	2015-04-15 21:38:58.621948359 +0200
+@@ -5,7 +5,7 @@
+ cnijnpr_SOURCES=\
+ 	cnijnpr.c
+ 
+-cnijnpr_LDADD = -lcnnet -lbscc2sts
++cnijnpr_LDADD = -lcnnet -lbscc2sts -ldl
+ cnijnpr_LDFLAGS = -L../../../com/libs_bin -L../../../lgmon/src
+ 
+ #AM_CFLAGS= -O2 -Wall
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-libpng15.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-libpng15.patch
new file mode 100644
index 000000000000..d9f9746a6ead
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-libpng15.patch
@@ -0,0 +1,32 @@
+--- a/cnijfilter/src/bjfimage.c	2012-05-28 05:38:48.580529587 +0200
++++ b/cnijfilter/src/bjfimage.c	2012-05-28 05:38:57.515417885 +0200
+@@ -945,8 +945,8 @@
+ 	short			tmpformat;
+ 	short			retbyte = 0;
+ 	short			bpp = 3;
+-	long			width = 0;
+-	long			length = 0;
++	png_uint_32		width = 0;
++	png_uint_32		length = 0;
+ 	long			maxvalue = 0;
+ 	long			rstep = 0;
+ 	long			RasterLength = 0;
+@@ -1574,7 +1574,7 @@
+ 		goto onErr;
+ 	}
+ 
+-	if (setjmp (png_p->jmpbuf))
++	if (setjmp (png_jmpbuf(png_p)))
+ 	{
+ 		png_destroy_read_struct(&png_p, &info_p, (png_infopp)NULL);
+ 		goto onErr;
+@@ -1585,7 +1587,7 @@ static short png_image_init( LPBJF_IMAGEINFO lpbjfimage )
+ 
+ 	png_read_info( png_p, info_p );
+ 
+-	png_get_IHDR( png_p, info_p, (unsigned long *)&width, (unsigned long *)&length, &bit_depth,
++	png_get_IHDR( png_p, info_p, &width, &length, &bit_depth,
+ 	              &color_type, &interlace_type, NULL, NULL);
+ 
+ 	/* not support Interlace */
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-ppd.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-ppd.patch
new file mode 100644
index 000000000000..5c45f6bf0a62
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.20-4-ppd.patch
@@ -0,0 +1,20 @@
+--- a/cngpijmon/src/bjcupsmon_cups.c	2012-06-01 14:45:32.054513422 +0200
++++ b/cngpijmon/src/bjcupsmon_cups.c	2012-06-01 14:46:28.921802482 +0200
+@@ -20,6 +20,7 @@
+ /*** Includes ***/
+ #include <cups/cups.h>
+ #include <cups/language.h>
++#include <cups/ppd.h>
+ #include <sys/types.h>
+ #include <unistd.h>
+ #include <pwd.h>
+--- a/backend/src/cnij_backend_common.c	2012-06-01 14:45:19.251673478 +0200
++++ b/backend/src/cnij_backend_common.c	2012-06-01 14:46:13.486995445 +0200
+@@ -38,6 +38,7 @@
+ // CUPS Header
+ #include <cups/cups.h>
+ #include <cups/ipp.h>
++#include <cups/ppd.h>
+ 
+ // Header file for CANON
+ #include "cnij_backend_common.h"
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.40-4-libpng15.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.40-4-libpng15.patch
new file mode 100644
index 000000000000..3fede32e10c3
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.40-4-libpng15.patch
@@ -0,0 +1,22 @@
+--- a/cnijfilter/src/bjfimage.c	2012-05-28 05:38:48.580529587 +0200
++++ b/cnijfilter/src/bjfimage.c	2012-05-28 05:38:57.515417885 +0200
+@@ -945,8 +945,8 @@
+ 	short			tmpformat;
+ 	short			retbyte = 0;
+ 	short			bpp = 3;
+-	long			width = 0;
+-	long			length = 0;
++	png_uint_32		width = 0;
++	png_uint_32		length = 0;
+ 	long			maxvalue = 0;
+ 	long			rstep = 0;
+ 	long			RasterLength = 0;
+@@ -1574,7 +1574,7 @@
+ 		goto onErr;
+ 	}
+ 
+-	if (setjmp (png_p->jmpbuf))
++	if (setjmp (png_jmpbuf(png_p)))
+ 	{
+ 		png_destroy_read_struct(&png_p, &info_p, (png_infopp)NULL);
+ 		goto onErr;
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch
new file mode 100644
index 000000000000..5d8e4844bb12
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch
@@ -0,0 +1,11 @@
+--- cngpijmon/cnijnpr/cnijnpr/Makefile.am	2016-11-13 01:57:23.494707086 +0100
++++ cngpijmon/cnijnpr/cnijnpr/Makefile.am	2016-11-13 01:57:37.183706841 +0100
+@@ -5,7 +5,7 @@
+ cnijnpr_SOURCES=\
+ 	cnijnpr.c
+ 
+-cnijnpr_LDADD = -lcnnet -lbscc2sts
++cnijnpr_LDADD = -lcnnet -lbscc2sts -ldl
+ cnijnpr_LDFLAGS = -L../../../com/libs_bin@ARC@ -L../../../lgmon/src
+ 
+ #AM_CFLAGS= -O2 -Wall
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-backend.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-backend.patch
new file mode 100644
index 000000000000..0d8c9b88003b
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-backend.patch
@@ -0,0 +1,21 @@
+--- a/backend/src/Makefile.am	2012-12-22 11:09:21.674631729 +0100
++++ b/backend/src/Makefile.am	2012-12-22 14:20:50.879566578 +0100
+@@ -1,6 +1,6 @@
+ ## Process this file with automake to produce Makefile.in
+ 
+-backend_bindir = /usr/lib/cups/backend
++backend_bindir = /usr/libexec/cups/backend
+ backend_bin_PROGRAMS = cnijusb
+ transform = 
+ 
+--- a/backendnet/backend/Makefile.am	2012-12-22 11:09:21.673631729 +0100
++++ b/backendnet/backend/Makefile.am	2012-12-22 14:20:20.176569425 +0100
+@@ -1,6 +1,6 @@
+ ## Process this file with automake to produce Makefile.in
+ 
+-backendnet_bindir = /usr/lib/cups/backend
++backendnet_bindir = /usr/libexec/cups/backend
+ backendnet_bin_PROGRAMS = cnijnet
+ transform = 
+ 
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-cups.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-cups.patch
new file mode 100644
index 000000000000..25f7b2eaff48
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libexec-cups.patch
@@ -0,0 +1,9 @@
+--- a/pstocanonij/filter/Makefile.am	2012-12-21 17:27:54.370964561 +0100
++++ b/pstocanonij/filter/Makefile.am	2012-12-21 18:22:48.804097963 +0100
+@@ -1,4 +1,4 @@
+-filterdir=$(libdir)/cups/filter
++filterdir=$(libexecdir)/cups/filter
+ 
+ filter_PROGRAMS= pstocanonij
+ 
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch
new file mode 100644
index 000000000000..eddd004614bb
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch
@@ -0,0 +1,75 @@
+--- backendnet/configure.in	2014-08-11 08:38:46.034984462 +0200
++++ backendnet/configure.in	2014-08-11 08:35:42.902985813 +0200
+@@ -19,7 +19,11 @@
+ AC_DEFINE_UNQUOTED(BJLIB_PATH, "$enable_libpath")
+ AC_SUBST(BJLIB_PATH)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ # Checks for programs.
+--- cnijfilter/configure.in	2014-08-11 08:39:44.426984031 +0200
++++ cnijfilter/configure.in	2014-08-11 08:35:19.788985984 +0200
+@@ -43,7 +43,11 @@
+ esac
+ AC_SUBST(CNCL_LIB_ID)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_PROG_CC
+--- cngpijmon/cnijnpr/configure.in	2014-08-11 08:41:12.712983380 +0200
++++ cngpijmon/cnijnpr/configure.in	2014-08-11 08:40:44.354983589 +0200
+@@ -37,7 +37,11 @@
+ 
+ CFLAGS="-O2"
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_OUTPUT(Makefile
+--- lgmon/configure.in	2014-08-11 08:41:56.070983060 +0200
++++ lgmon/configure.in	2014-08-11 08:34:47.338986223 +0200
+@@ -37,7 +37,11 @@
+ esac
+ AC_SUBST(CNCL_LIB_ID)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_PROG_CC
+--- printui/configure.in	2014-08-11 08:33:40.208986718 +0200
++++ printui/configure.in	2014-08-11 08:27:46.788989326 +0200
+@@ -97,7 +97,11 @@
+ XML2_CFLAGS=`xml2-config --cflags`
+ AC_SUBST(XML2_CFLAGS)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_OUTPUT([
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-cups-1.6.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-cups-1.6.patch
new file mode 100644
index 000000000000..029979c6df58
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-cups-1.6.patch
@@ -0,0 +1,260 @@
+--- a/cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:24:56.544741952 +0100
++++ b/cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:30:31.112735961 +0100
+@@ -214,8 +215,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = IPP_GET_PRINTER_ATTRIBUTES;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, IPP_GET_PRINTER_ATTRIBUTES);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();			// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19 
+ 				
+@@ -224,12 +225,12 @@
+ 		ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, pURI);
+ 
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				retVal = ID_ERR_CUPS_API_FAILED;
+ 			}
+ 			else {
+ 				if ((pAttribute = ippFindAttribute(pResponse, "printer-state", IPP_TAG_ENUM)) != NULL) {
+-					printerState = (ipp_state_t)pAttribute->values[0].integer;
++					printerState = ippGetInteger(pAttribute, 0);
+ 				}
+ 			}
+ 			
+@@ -287,8 +288,8 @@
+ 		else {
+ 			pRequest = ippNew();
+ 			
+-			pRequest->request.op.operation_id = IPP_GET_PRINTER_ATTRIBUTES;
+-			pRequest->request.op.request_id   = 1;
++			ippSetOperation(pRequest, IPP_GET_PRINTER_ATTRIBUTES);
++			ippSetRequestId(pRequest, 1);
+ 			
+ 			pLanguage = bjcupsLangDefault();		// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 			
+@@ -297,7 +298,7 @@
+ 			ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, printerURI);
+ 			
+ 			if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-				if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++				if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 					retVal = ID_ERR_CUPS_API_FAILED;
+ 				}
+ 				else {
+@@ -309,7 +310,7 @@
+ 					//}
+ 					pAttribute = ippFindAttribute(pResponse, "printer-state-message", IPP_TAG_TEXT);
+ 					if (pAttribute != NULL) {
+-						strncpy(pStatus, pAttribute->values[0].string.text, bufSize);
++						strncpy(pStatus, ippGetString(pAttribute, 0, NULL), bufSize);
+ 					}
+ 				}
+ 				ippDelete(pResponse);
+@@ -368,8 +369,8 @@
+ 			else {
+ 				pRequest = ippNew();
+ 				
+-				pRequest->request.op.operation_id = IPP_CANCEL_JOB;
+-				pRequest->request.op.request_id   = 1;
++				ippSetOperation(pRequest, IPP_CANCEL_JOB);
++				ippSetRequestId(pRequest, 1);
+ 				
+ 				pLanguage = bjcupsLangDefault();		// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 				
+@@ -380,7 +381,7 @@
+ 				ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_NAME, "requesting-user-name", NULL, cupsUser());
+ 				
+ 				if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/jobs/")) != NULL) {
+-					if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++					if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 						retVal = ID_ERR_CUPS_API_FAILED;
+ 					}
+ 					ippDelete(pResponse);
+@@ -443,8 +444,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = IPP_GET_JOBS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, IPP_GET_JOBS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -455,31 +456,31 @@
+ 		ippAddStrings(pRequest, IPP_TAG_OPERATION, IPP_TAG_KEYWORD, "requested-attributes",(int)(sizeof(jobattrs) / sizeof(jobattrs[0])), NULL, jobattrs);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				retVal = ID_ERR_CUPS_API_FAILED;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_JOB) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_JOB) {
+-						if (strcmp(pAttribute->name, "job-id") == 0 && pAttribute->value_tag == IPP_TAG_INTEGER) {
+-							jobID = pAttribute->values[0].integer;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_JOB) {
++						if (strcmp(ippGetName(pAttribute), "job-id") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_INTEGER) {
++							jobID = ippGetInteger(pAttribute, 0);
+ 						}
+-						if (strcmp(pAttribute->name, "job-state") == 0 && pAttribute->value_tag == IPP_TAG_ENUM) {
+-							jobState = (ipp_jstate_t)pAttribute->values[0].integer;
++						if (strcmp(ippGetName(pAttribute), "job-state") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_ENUM) {
++							jobState = (ipp_jstate_t)ippGetInteger(pAttribute, 0);
+ 						}
+-						if (strcmp(pAttribute->name, "job-originating-user-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pJobUserName = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "job-originating-user-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pJobUserName = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (jobState == IPP_JOB_PROCESSING) {
+ 						if (pJobUserName != NULL) {
+@@ -496,7 +497,7 @@
+ 					}
+ 
+ 					if (pAttribute != NULL)
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+ 			
+@@ -554,8 +555,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = CUPS_GET_PRINTERS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, CUPS_GET_PRINTERS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -564,28 +565,28 @@
+ 		ippAddStrings(pRequest, IPP_TAG_OPERATION, IPP_TAG_KEYWORD, "requested-attributes", sizeof(attributes) / sizeof(attributes[0]), NULL, attributes);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				retVal = ID_ERR_CUPS_API_FAILED;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_PRINTER) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_PRINTER) {
+-						if (strcmp(pAttribute->name, "printer-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pPrinter = pAttribute->values[0].string.text;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_PRINTER) {
++						if (strcmp(ippGetName(pAttribute), "printer-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pPrinter = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						if (strcmp(pAttribute->name, "printer-uri-supported") == 0 && pAttribute->value_tag == IPP_TAG_URI) {
+-							pUri = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "device-uri") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_URI) {
++							pURI = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					
+ 					// Tora 020418: Compare two printer names ignoring the character case.
+@@ -602,7 +603,7 @@
+ 					}
+ 
+ 					if (pAttribute != NULL)
+-						 pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+ 			
+@@ -657,8 +658,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = CUPS_GET_PRINTERS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, CUPS_GET_PRINTERS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -667,28 +668,28 @@
+ 		ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, NULL);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				retVal = ID_ERR_CUPS_API_FAILED;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_PRINTER) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_PRINTER) {
+-						if (strcmp(pAttribute->name, "printer-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pPrinter = pAttribute->values[0].string.text;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_PRINTER) {
++						if (strcmp(ippGetName(pAttribute), "printer-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pPrinter = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						if (strcmp(pAttribute->name, "device-uri") == 0 && pAttribute->value_tag == IPP_TAG_URI) {
+-							pDUri = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "device-uri") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_URI) {
++							pDUri = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 
+ 					if (strcasecmp(pDestName, pPrinter) == 0) {
+@@ -697,7 +698,7 @@
+ 					}
+ 					
+ 					if (pAttribute != NULL)
+-						 pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+ 			
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-headers.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-headers.patch
new file mode 100644
index 000000000000..652766ddc6fe
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-6-headers.patch
@@ -0,0 +1,11 @@
+--- a/cngpijmon/cnijnpr/cnijnpr/cnijnpr.c	2016-11-13 01:48:51.814716249 +0100
++++ b/cngpijmon/cnijnpr/cnijnpr/cnijnpr.c	2016-11-13 01:49:50.523715198 +0100
+@@ -34,6 +34,8 @@
+ #include <sys/ioctl.h>
+ #include <net/if.h>
+ #include <sys/sysctl.h>
++#include <sys/types.h>
++#include <unistd.h>
+ #include <config.h>
+ #include <fcntl.h>
+ 
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-1-cups-1.6.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-1-cups-1.6.patch
new file mode 100644
index 000000000000..8446b21e1596
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-1-cups-1.6.patch
@@ -0,0 +1,62 @@
+--- a/cngpij/cngpij/bjcups.c
++++ b/cngpij/cngpij/bjcups.c
+@@ -698,8 +719,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = CUPS_GET_PRINTERS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, CUPS_GET_PRINTERS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -708,29 +729,29 @@
+ 		ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, NULL);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				fputs("ERROR: IPP ERROR\n", stderr);
+ 				goto onErr;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_PRINTER) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_PRINTER) {
+-						if (strcmp(pAttribute->name, "printer-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pPrinter = pAttribute->values[0].string.text;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_PRINTER) {
++						if (strcmp(ippGetName(pAttribute), "printer-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pPrinter = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						if (strcmp(pAttribute->name, "device-uri") == 0 && pAttribute->value_tag == IPP_TAG_URI) {
+-							pDUri = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "device-uri") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_URI) {
++							pDUri = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 
+ 					if (strcasecmp(pDestName, pPrinter) == 0) {
+@@ -739,7 +760,7 @@
+ 					}
+ 					
+ 					if (pAttribute != NULL)
+-						 pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-5-abi_x86_32.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-5-abi_x86_32.patch
new file mode 100644
index 000000000000..585cfe9b46d6
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-5-abi_x86_32.patch
@@ -0,0 +1,75 @@
+--- a/backendnet/configure.in	2014-08-11 08:38:46.034984462 +0200
++++ b/backendnet/configure.in	2014-08-11 08:35:42.902985813 +0200
+@@ -19,7 +19,11 @@
+ AC_DEFINE_UNQUOTED(BJLIB_PATH, "$enable_libpath")
+ AC_SUBST(BJLIB_PATH)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ # Checks for programs.
+--- a/cnijfilter/configure.in	2014-08-11 08:39:44.426984031 +0200
++++ b/cnijfilter/configure.in	2014-08-11 08:35:19.788985984 +0200
+@@ -43,7 +43,11 @@
+ esac
+ AC_SUBST(CNCL_LIB_ID)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_PROG_CC
+--- a/cngpijmon/cnijnpr/configure.in	2014-08-11 08:41:12.712983380 +0200
++++ b/cngpijmon/cnijnpr/configure.in	2014-08-11 08:40:44.354983589 +0200
+@@ -37,7 +37,11 @@
+ 
+ CFLAGS="-O2"
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_OUTPUT(Makefile
+--- a/lgmon/configure.in	2014-08-11 08:41:56.070983060 +0200
++++ b/lgmon/configure.in	2014-08-11 08:34:47.338986223 +0200
+@@ -37,7 +37,11 @@
+ esac
+ AC_SUBST(CNCL_LIB_ID)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_PROG_CC
+--- a/maintenance/configure.in	2014-08-11 08:33:40.208986718 +0200
++++ b/maintenance/configure.in	2014-08-11 08:27:46.788989326 +0200
+@@ -97,7 +97,11 @@
+ XML2_CFLAGS=`xml2-config --cflags`
+ AC_SUBST(XML2_CFLAGS)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_OUTPUT([
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-cups-1.6.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-cups-1.6.patch
new file mode 100644
index 000000000000..6b51d4837d45
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-cups-1.6.patch
@@ -0,0 +1,87 @@
+diff --git a/cngpijmnt/src/getipc.c b/cngpijmnt/src/getipc.c
+index 8688032..54c7933 100755
+--- a/cngpijmnt/src/getipc.c
++++ b/cngpijmnt/src/getipc.c
+@@ -42,7 +42,7 @@ int GetIPCData(LPIPCU pipc, char *sname)
+ 	int server_fd;
+ 	int client_fd;
+ 	char buf[128];
+-	size_t len;
++	socklen_t len;
+ 	short ret = RET_ERROR;
+ 
+ 	if( (server_fd = socket(PF_UNIX, SOCK_STREAM, 0)) < 0 )
+
+--- a/cngpijmnt/src/main.c	2016-11-12 23:39:03.534855723 +0100
++++ b/cngpijmnt/src/main.c	2016-11-12 23:47:02.521847145 +0100
+@@ -308,8 +308,8 @@
+ 					*pResponse;					// Pointer to CUPS IPP response.
+ 	ipp_attribute_t	*pAttribute;				// Pointer to CUPS attributes.
+ 	cups_lang_t		*pLanguage;					// Pointer to language.
+-	char			*pPrinter = NULL;			// Pointer to printer name.
+-	char			*pDUri = NULL;				// Pointer to Device uri.
++	const char			*pPrinter = NULL;			// Pointer to printer name.
++	const char			*pDUri = NULL;				// Pointer to Device uri.
+ 	short			retVal = -1;	// Return value.
+ /*** Parameters end ***/
+ 	
+@@ -321,8 +321,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = CUPS_GET_PRINTERS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, CUPS_GET_PRINTERS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -331,29 +331,29 @@
+ 		ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, NULL);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				fputs("ERROR: IPP ERROR\n", stderr);
+ 				goto onErr;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_PRINTER) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_PRINTER) {
+-						if (strcmp(pAttribute->name, "printer-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pPrinter = pAttribute->values[0].string.text;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_PRINTER) {
++						if (strcmp(ippGetName(pAttribute), "printer-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pPrinter = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						if (strcmp(pAttribute->name, "device-uri") == 0 && pAttribute->value_tag == IPP_TAG_URI) {
+-							pDUri = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "device-uri") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_URI) {
++							pDUri = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 
+ 					if (strcasecmp(pDestName, pPrinter) == 0) {
+@@ -362,7 +362,7 @@
+ 					}
+ 					
+ 					if (pAttribute != NULL)
+-						 pAttribute = pAttribute->next;
++						 pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+ 			
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-headers.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-headers.patch
new file mode 100644
index 000000000000..e68b1c055873
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.80-6-headers.patch
@@ -0,0 +1,70 @@
+diff --git a/cnijfilter/src/bjfilter.c b/cnijfilter/src/bjfilter.c
+index 926d745..68f3e57 100755
+--- a/cnijfilter/src/bjfilter.c
++++ b/cnijfilter/src/bjfilter.c
+@@ -26,6 +26,7 @@
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <unistd.h>
++#include <ctype.h>
+ #include <popt.h>
+ #include <time.h>
+ #include <string.h>
+diff --git a/cnijfilter/src/bjfimage.c b/cnijfilter/src/bjfimage.c
+index 7c2feda..9231caf 100755
+--- a/cnijfilter/src/bjfimage.c
++++ b/cnijfilter/src/bjfimage.c
+@@ -39,6 +39,8 @@
+ 
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <unistd.h>
++#include <string.h>
+ #include <png.h>
+ 
+ #include "cpktypes.h"
+diff --git a/cnijfilter/src/bjfoption.c b/cnijfilter/src/bjfoption.c
+index 5465534..64a5187 100755
+--- a/cnijfilter/src/bjfoption.c
++++ b/cnijfilter/src/bjfoption.c
+@@ -26,6 +26,7 @@
+ 
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <ctype.h>
+ #include <popt.h>
+ #include <string.h>
+ 
+diff --git a/cnijfilter/src/bjfpos.h b/cnijfilter/src/bjfpos.h
+index 64086da..aeb04f7 100755
+--- a/cnijfilter/src/bjfpos.h
++++ b/cnijfilter/src/bjfpos.h
+@@ -84,6 +84,7 @@ typedef struct BJF_MARGIN_INFO				/* borderless information  */
+ extern void bjf_pos_img_init( LPBJF_POS_IMGINFO lpimginfo );
+ extern void bjf_pos_prn_init( LPBJF_POS_PRNINFO lpprninfo );
+ extern void bjf_pos_init( LPBJF_POSINFO lpposinfo );
++extern void bjf_margin_init( LPBJF_MARGIN_INFO );
+ extern short bjf_pos_imageresolution( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO );
+ extern short bjf_pos_imageresolution_fit( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO );
+ extern short bjf_pos_imageresolution_center( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO );
+@@ -120,6 +121,7 @@ extern short ImageScaling(LPBJF_POS_PRNINFO, LPBJF_POSINFO,short);
+ extern short ImageCenter( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO );
+ extern short ImageCut( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO );
+ extern short MarginInit(LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO);
++extern short SetExtLevel( LPBJF_MARGIN_INFO, short);
+ extern short SetExtMargin(LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO, LPBJFLTOVERMARGININFO);
+ extern short SetBbox(LPBJF_OPTINFO , LPBJF_POS_IMGINFO , LPBJF_POSINFO , LPBJF_MARGIN_INFO , int , int);
+ short bjf_pos_set_paperwidth( LPBJF_MARGIN_INFO , long );
+diff --git a/cnijfilter/src/getipc.c b/cnijfilter/src/getipc.c
+index e6973b0..ec7f8b5 100755
+--- a/cnijfilter/src/getipc.c
++++ b/cnijfilter/src/getipc.c
+@@ -43,7 +43,7 @@ short GetIPCData(LPIPCU pipc, char *sname)
+ 	struct sockaddr_un		sun;
+ 	int						s, c;
+ 	char					buf[128];
+-	size_t					adrlen;
++	socklen_t				adrlen;
+ 	short					ret = RET_ERROR;
+ 
+ 	if ((s = socket(PF_UNIX, SOCK_STREAM, 0)) < 0)
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.90-6-headers.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.90-6-headers.patch
new file mode 100644
index 000000000000..c1c4a5402ed8
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.90-6-headers.patch
@@ -0,0 +1,69 @@
+diff --git a/cnijfilter/src/bjfilter.c b/cnijfilter/src/bjfilter.c
+index 926d745..68f3e57 100755
+--- a/cnijfilter/src/bjfilter.c
++++ b/cnijfilter/src/bjfilter.c
+@@ -26,6 +26,7 @@
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <unistd.h>
++#include <ctype.h>
+ #include <popt.h>
+ #include <time.h>
+ #include <string.h>
+diff --git a/cnijfilter/src/bjfimage.c b/cnijfilter/src/bjfimage.c
+index 7c2feda..9231caf 100755
+--- a/cnijfilter/src/bjfimage.c
++++ b/cnijfilter/src/bjfimage.c
+@@ -26,6 +26,7 @@
+ 
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <unistd.h>
+ #include <string.h>
+ 
+ #include "cpktypes.h"
+diff --git a/cnijfilter/src/bjfoption.c b/cnijfilter/src/bjfoption.c
+index 5465534..64a5187 100755
+--- a/cnijfilter/src/bjfoption.c
++++ b/cnijfilter/src/bjfoption.c
+@@ -26,6 +26,7 @@
+ 
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <ctype.h>
+ #include <popt.h>
+ #include <string.h>
+ 
+diff --git a/cnijfilter/src/bjfpos.h b/cnijfilter/src/bjfpos.h
+index 64086da..aeb04f7 100755
+--- a/cnijfilter/src/bjfpos.h
++++ b/cnijfilter/src/bjfpos.h
+@@ -84,6 +84,7 @@ typedef struct BJF_MARGIN_INFO				/* borderless information  */
+ extern void bjf_pos_img_init( LPBJF_POS_IMGINFO lpimginfo );
+ extern void bjf_pos_prn_init( LPBJF_POS_PRNINFO lpprninfo );
+ extern void bjf_pos_init( LPBJF_POSINFO lpposinfo );
++extern void bjf_margin_init( LPBJF_MARGIN_INFO );
+ extern short bjf_pos_imageresolution( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO );
+ extern short bjf_pos_imageresolution_fit( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO );
+ extern short bjf_pos_imageresolution_center( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO );
+@@ -120,6 +121,7 @@ extern short ImageScaling(LPBJF_POS_PRNINFO, LPBJF_POSINFO,short);
+ extern short ImageCenter( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO );
+ extern short ImageCut( LPBJF_POS_IMGINFO, LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO );
+ extern short MarginInit(LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO);
++extern short SetExtLevel( LPBJF_MARGIN_INFO, short);
+ extern short SetExtMargin(LPBJF_POS_PRNINFO, LPBJF_POSINFO, LPBJF_MARGIN_INFO, LPBJFLTOVERMARGININFO);
+ extern short SetBbox(LPBJF_OPTINFO , LPBJF_POS_IMGINFO , LPBJF_POSINFO , LPBJF_MARGIN_INFO , int , int);
+ short bjf_pos_set_paperwidth( LPBJF_MARGIN_INFO , long );
+diff --git a/cnijfilter/src/getipc.c b/cnijfilter/src/getipc.c
+index e6973b0..ec7f8b5 100755
+--- a/cnijfilter/src/getipc.c
++++ b/cnijfilter/src/getipc.c
+@@ -43,7 +43,7 @@ short GetIPCData(LPIPCU pipc, char *sname)
+ 	struct sockaddr_un		sun;
+ 	int						s, c;
+ 	char					buf[128];
+-	size_t					adrlen;
++	socklen_t				adrlen;
+ 	short					ret = RET_ERROR;
+ 
+ 	if ((s = socket(PF_UNIX, SOCK_STREAM, 0)) < 0)
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch
new file mode 100644
index 000000000000..f55e79a24c9f
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch
@@ -0,0 +1,10 @@
+--- cnijbe/src/Makefile.am	2014-08-08 22:40:21.697967931 +0200
++++ cnijbe/src/Makefile.am	2014-08-08 22:41:44.972967317 +0200
+@@ -1,6 +1,6 @@
+ ## Process this file with automake to produce Makefile.in
+ 
+-cnijbe_bindir = /usr/lib/cups/backend
++cnijbe_bindir = /usr/libexec/cups/backend
+ cnijbe_bin_PROGRAMS = cnijbe
+ transform = 
+ 
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch
new file mode 100644
index 000000000000..1c04c49fc45c
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch
@@ -0,0 +1,9 @@
+--- cmdtocanonij/filter/Makefile.am	2012-12-21 17:27:54.370964561 +0100
++++ cmdtocanonij/filter/Makefile.am	2012-12-21 18:22:48.804097963 +0100
+@@ -1,4 +1,4 @@
+-filterdir=$(libdir)/cups/filter
++filterdir=$(libexecdir)/cups/filter
+ 
+ filter_PROGRAMS= cmdtocanonij
+ 
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch
new file mode 100644
index 000000000000..bbd0dcb152dd
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch
@@ -0,0 +1,10 @@
+--- backend/src/cnij_backend_common.c	2016-11-13 00:08:34.600824006 +0100
++++ backend/src/cnij_backend_common.c	2016-11-13 00:08:52.037823694 +0100
+@@ -37,6 +37,7 @@
+ // CUPS Header
+ #include <cups/cups.h>
+ #include <cups/ipp.h>
++#include <cups/ppd.h>
+ 
+ // Header file for CANON
+ #include "cnij_backend_common.h"
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch
new file mode 100644
index 000000000000..d3b00f528098
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch
@@ -0,0 +1,45 @@
+--- backendnet/configure.in	2014-08-11 08:38:46.034984462 +0200
++++ backendnet/configure.in	2014-08-11 08:35:42.902985813 +0200
+@@ -19,7 +19,11 @@
+ AC_DEFINE_UNQUOTED(BJLIB_PATH, "$enable_libpath")
+ AC_SUBST(BJLIB_PATH)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ # Checks for programs.
+--- cnijfilter/configure.in	2014-08-11 08:39:44.426984031 +0200
++++ cnijfilter/configure.in	2014-08-11 08:35:19.788985984 +0200
+@@ -43,7 +43,11 @@
+ esac
+ AC_SUBST(CNCL_LIB_ID)
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_PROG_CC
+--- cnijnpr/configure.in	2014-08-11 08:41:12.712983380 +0200
++++ cnijnpr/configure.in	2014-08-11 08:40:44.354983589 +0200
+@@ -37,7 +37,11 @@
+ 
+ CFLAGS="-O2"
+ 
+-ARC=`getconf LONG_BIT`
++case "$ABI" in
++    x86) ARC=32;;
++    amd64) ARC=64;;
++    *) ARC=`getconf LONG_BIT`;;
++esac
+ AC_SUBST(ARC)
+ 
+ AC_OUTPUT(Makefile
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch
new file mode 100644
index 000000000000..824892d2a9a0
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch
@@ -0,0 +1,11 @@
+--- cnijnpr/src/cnijnpr.c	2016-11-13 21:51:33.844977618 +0100
++++ cnijnpr/src/cnijnpr.c	2016-11-13 21:52:03.129977094 +0100
+@@ -34,6 +34,8 @@
+ #include <sys/ioctl.h>
+ #include <net/if.h>
+ #include <sys/sysctl.h>
++#include <sys/types.h>
++#include <unistd.h>
+ #include <config.h>
+ #include <fcntl.h>
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 722f3a30f3a4..6d6caf87dfb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25223,6 +25223,8 @@ in
 
   cnijfilter2 = callPackage ../misc/cups/drivers/cnijfilter2 { };
 
+  cnijfilter-common = callPackage ../misc/cups/drivers/cnijfilter-common {};
+
   darcnes = callPackage ../misc/emulators/darcnes { };
 
   darling-dmg = callPackage ../tools/filesystems/darling-dmg { };
