From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helper tool to track XenServer components within nixpkgs
Date: Mon, 06 Jul 2015 23:08:04 +0000
Message-ID: <8673.patch.09c3e2f129ae@nixpkgs.nixlore.dev>
In-Reply-To: <8673@nixpkgs.nixlore.dev>
References: <8673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8673/commits/09c3e2f129ae93f7d16c723c6f346cd70774b390
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xenserver-buildroot/default.nix           |  54 +++++++
 .../xenserver-buildroot/translation.table     | 136 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 192 insertions(+)
 create mode 100644 pkgs/applications/virtualization/xenserver-buildroot/default.nix
 create mode 100644 pkgs/applications/virtualization/xenserver-buildroot/translation.table

diff --git a/pkgs/applications/virtualization/xenserver-buildroot/default.nix b/pkgs/applications/virtualization/xenserver-buildroot/default.nix
new file mode 100644
index 000000000000..efea88f444c3
--- /dev/null
+++ b/pkgs/applications/virtualization/xenserver-buildroot/default.nix
@@ -0,0 +1,54 @@
+{stdenv, fetchurl, fetchgit, nix-template-rpm }:
+
+# Xenserver buildroot of somehow around XenServer 6.5.
+# Xenserver is not an application by itself, but just a collection of components.
+# This package only provides the build inputs to actually build the components of xenserver.
+stdenv.mkDerivation rec {
+  name = "xenserver-${version}";
+  version = "2015012901";
+
+  src = fetchgit {
+    url = "https://github.com/xenserver/buildroot";
+    rev = "5e9892582c3733416bf8b6ebf9aece8cefa15b28";
+    sha256 = "6ee4288fb715e1315ff0cc7923ec1efe896be176d6697a7d56015b77b4317447";
+  };
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  buildInputs = [ nix-template-rpm ];
+
+    #cp ${ ./buildRootInput.nix } $out/usr/share/buildroot/buildRootInput.nix
+  installPhase = ''
+    mkdir -p $out/usr/share/buildroot
+    cp -r SPECS $out/usr/share/buildroot/
+    cp -r SOURCES $out/usr/share/buildroot/
+    cp ${ ./translation.table } $out/usr/share/buildroot/translation.table
+
+    #
+    # generate script to update buildRootInput.nix
+    #
+    mkdir -p $out/bin
+    cat << EOF > $out/bin/xapi-generate-nix-buildRootInput
+    #!$SHELL
+    if [ -e nixpkgs ] || [ -e buildRootInput.nix ] || [ -e translation.table ]
+    then
+      echo "Error: directory 'nixpkgs', file 'buildRootInput.nix' or file 'translation.table' does already exist!"
+      exit 1
+    fi
+
+    tmpDir=\$(mktemp -d)
+    mkdir -p nixpkgs/top-level
+    cd nixpkgs
+    ${nix-template-rpm}/bin/nix-template-rpm -m XENSERVER_MAINTAINER -i $out/usr/share/buildroot/SOURCES/ -o applications/virtualization/xapi -a top-level/all-packages.nix -t $out/usr/share/buildroot/translation.table -u ../translation.table "\$@" $out/usr/share/buildroot/SPECS/*.spec
+    cd ..
+    EOF
+
+    chmod +x $out/bin/xapi-generate-nix-buildRootInput
+    '';
+
+  meta = {
+    homepage = http://www.xenserver.org;
+    description = "XenServer/XAPI build input";
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xenserver-buildroot/translation.table b/pkgs/applications/virtualization/xenserver-buildroot/translation.table
new file mode 100644
index 000000000000..6dc894f656c1
--- /dev/null
+++ b/pkgs/applications/virtualization/xenserver-buildroot/translation.table
@@ -0,0 +1,136 @@
+blktap				applications/virtualization/xapi/blktap			blktap
+cppo				development/tools/ocaml/cppo				cppo
+derivingOcsigen			applications/virtualization/xapi/deriving-ocsigen	deriving-ocsigen
+ezlvm				applications/virtualization/xapi/ezlvm			ezlvm
+ffs				applications/virtualization/xapi/ffs			ffs
+forkexecd			applications/virtualization/xapi/forkexecd		forkexecd
+libnl3				os-specific/linux/libnl					libnl
+linuxGuestLoader		applications/virtualization/xapi/linux-guest-loader	linux-guest-loader
+messageSwitch			applications/virtualization/xapi/message-switch		message-switch
+mirageTestvm			applications/virtualization/xapi/mirage-testvm		mirage-testvm
+oasis				development/tools/ocaml/oasis				ocaml_oasis
+ocaml_async			development/ocaml-modules/ocaml-async			ocaml_async
+ocaml_asyncExtra		development/ocaml-modules/ocaml-async-extra		ocaml_async-extra
+ocaml_asyncFind			development/ocaml-modules/ocaml-async-find		ocaml_async-find
+ocaml_asyncInotify		development/ocaml-modules/ocaml-async-inotify		ocaml_async-inotify
+ocaml_asyncKernel		development/ocaml-modules/ocaml-async-kernel		ocaml_async-kernel
+ocaml_asyncUnix			development/ocaml-modules/ocaml-async-unix		ocaml_async-unix
+ocaml_backtrace			development/ocaml-modules/ocaml-backtrace		ocaml_backtrace
+ocaml_binProt			development/ocaml-modules/ocaml-bin-prot			ocaml_bin-prot
+ocaml_biniou			development/ocaml-modules/biniou			biniou
+ocaml_camomile			development/ocaml-modules/camomile			camomile
+ocaml_cdrom			development/ocaml-modules/ocaml-cdrom			ocaml_cdrom
+ocaml_cmdliner			development/ocaml-modules/cmdliner			cmdliner
+ocaml_cohttp			development/ocaml-modules/ocaml-cohttp			ocaml_cohttp
+ocaml_comparelib		development/ocaml-modules/ocaml-comparelib		ocaml_comparelib
+ocaml_conduit			development/ocaml-modules/ocaml-conduit			ocaml_conduit
+ocaml_core			development/ocaml-modules/ocaml-core			ocaml_core
+ocaml_coreKernel		development/ocaml-modules/ocaml-core-kernel		ocaml_core-kernel
+ocaml_cow			development/ocaml-modules/ocaml-cow			ocaml_cow
+ocaml_crc			development/ocaml-modules/ocaml-crc			ocaml_crc
+ocaml_cstruct			development/ocaml-modules/ocaml-cstruct			ocaml_cstruct
+ocaml_ctypes			development/ocaml-modules/ocaml-ctypes			ocaml_ctypes
+ocaml_customPrintf		development/ocaml-modules/ocaml-custom-printf		ocaml_custom-printf
+ocaml_dyntype			development/ocaml-modules/ocaml-dyntype			ocaml_dyntype
+ocaml_easyFormat		development/ocaml-modules/easy-format			easy-format
+ocaml_enumerate			development/ocaml-modules/ocaml-enumerate		ocaml_enumerate
+ocaml_evtchn			development/ocaml-modules/ocaml-evtchn			ocaml_evtchn
+ocaml_ezjsonm			development/ocaml-modules/ocaml-ezjsonm			ocaml_ezjsonm
+ocaml_fdSendRecv		development/ocaml-modules/ocaml-fd-send-recv		ocaml_fd-send-recv
+ocaml_fieldslib			development/ocaml-modules/fieldslib			fieldslib
+ocaml_fileutils			development/ocaml-modules/ocaml-fileutils		ocaml_fileutils
+ocaml_gnt			development/ocaml-modules/ocaml-gnt			ocaml_gnt
+ocaml_herelib			development/ocaml-modules/ocaml-herelib			ocaml_herelib
+ocaml_inotify			development/ocaml-modules/ocaml-inotify			ocaml_inotify
+ocaml_ioPage			development/ocaml-modules/ocaml-io-page			ocaml_io-page
+ocaml_ipaddr			development/ocaml-modules/ocaml-ipaddr			ocaml_ipaddr
+ocaml_jsonm			development/ocaml-modules/ocaml-jsonm			ocaml_jsonm
+ocaml_lambdaTerm		development/ocaml-modules/lambda-term			lambdaTerm
+ocaml_libvirt			development/ocaml-modules/ocaml-libvirt			ocaml_libvirt
+ocaml_lwt			development/ocaml-modules/lwt				ocaml_lwt
+ocaml_mirage			development/ocaml-modules/ocaml-mirage			ocaml_mirage
+ocaml_mirageBlockXen		development/ocaml-modules/ocaml-mirage-block-xen		ocaml_mirage-block-xen
+ocaml_mirageClockUnix		development/ocaml-modules/ocaml-mirage-clock-unix		ocaml_mirage-clock-unix
+ocaml_mirageClockXen		development/ocaml-modules/ocaml-mirage-clock-xen		ocaml_mirage-clock-xen
+ocaml_mirageConsoleXen		development/ocaml-modules/ocaml-mirage-console-xen	ocaml_mirage-console-xen
+ocaml_mirageTypes		development/ocaml-modules/ocaml-mirage-types		ocaml_mirage-types
+ocaml_mirageXen			development/ocaml-modules/ocaml-mirage-xen		ocaml_mirage-xen
+ocaml_nbd			development/ocaml-modules/ocaml-nbd			ocaml_nbd
+ocaml_netdev			development/ocaml-modules/ocaml-netdev			ocaml_netdev
+ocaml_netlink			development/ocaml-modules/ocaml-netlink			ocaml_netlink
+ocaml_obuild			development/ocaml-modules/ocaml-obuild			ocaml_obuild
+ocaml_oclock			development/ocaml-modules/ocaml-oclock			ocaml_oclock
+ocaml_ocplibEndian		development/ocaml-modules/ocaml-ocplib-endian		ocaml_ocplib-endian
+ocaml_odn			development/ocaml-modules/odn				ocaml_data_notation
+ocaml_omd			development/ocaml-modules/ocaml-omd			ocaml_omd
+ocaml_opasswd			development/ocaml-modules/ocaml-opasswd			ocaml_opasswd
+ocaml_ounit			development/ocaml-modules/ounit				ounit
+ocaml_paBench			development/ocaml-modules/ocaml-pa-bench			ocaml_pa-bench
+ocaml_paOunit			development/ocaml-modules/ocaml-pa-ounit			ocaml_pa-ounit
+ocaml_paPipebang		development/ocaml-modules/ocaml-pa-pipebang		ocaml_pa-pipebang
+ocaml_paTest			development/ocaml-modules/ocaml-pa-test			ocaml_pa-test
+ocaml_qmp			development/ocaml-modules/ocaml-qmp			ocaml_qmp
+ocaml_re			development/ocaml-modules/ocaml-re			ocaml_re
+ocaml_react			development/ocaml-modules/react				ocaml_react
+ocaml_rpc			development/ocaml-modules/ocaml-rpc			ocaml_rpc
+ocaml_rrdTransport		development/ocaml-modules/ocaml-rrd-transport		ocaml_rrd-transport
+ocaml_rrddPlugin		development/ocaml-modules/ocaml-rrdd-plugin		ocaml_rrdd-plugin
+ocaml_sexplib			development/ocaml-modules/sexplib			ocaml_sexplib
+ocaml_sha			development/ocaml-modules/ocaml-sha			ocaml_sha
+ocaml_sharedMemoryRing		development/ocaml-modules/ocaml-shared-memory-ring	ocaml_shared-memory-ring
+ocaml_ssl			development/ocaml-modules/ssl				ocaml_ssl
+ocaml_stdext			development/ocaml-modules/ocaml-stdext			ocaml_stdext
+ocaml_stringext			development/ocaml-modules/ocaml-stringext		ocaml_stringext
+ocaml_tapctl			development/ocaml-modules/ocaml-tapctl			ocaml_tapctl
+ocaml_tar			development/ocaml-modules/ocaml-tar			ocaml_tar
+ocaml_testvmlib			development/ocaml-modules/ocaml-testvmlib		ocaml_testvmlib
+ocaml_text			development/ocaml-modules/ocaml-text			ocaml_text
+ocaml_textutils			development/ocaml-modules/ocaml-textutils		ocaml_textutils
+ocaml_typeConv			development/ocaml-modules/type_conv			type_conv
+ocaml_typerep			development/ocaml-modules/ocaml-typerep			ocaml_typerep
+ocaml_ulex			development/ocaml-modules/ulex				ulex
+ocaml_uri			development/ocaml-modules/ocaml-uri			ocaml_uri
+ocaml_uuidm			development/ocaml-modules/ocaml-uuidm			ocaml_uuidm
+ocaml_uutf			development/ocaml-modules/uutf				ocaml_uutf
+ocaml_variantslib		development/ocaml-modules/ocaml-variantslib		ocaml_variantslib
+ocaml_vchan			development/ocaml-modules/ocaml-vchan			ocaml_vchan
+ocaml_vhd			development/ocaml-modules/ocaml-vhd			ocaml_vhd
+ocaml_xcpIdl			development/ocaml-modules/ocaml-xcp-idl			ocaml_xcp-idl
+ocaml_xcpInventory		development/ocaml-modules/ocaml-xcp-inventory		ocaml_xcp-inventory
+ocaml_xcpRrd			development/ocaml-modules/ocaml-xcp-rrd			ocaml_xcp-rrd
+ocaml_xenApiClient		development/ocaml-modules/ocaml-xen-api-client		ocaml_xen-api-client
+ocaml_xenApiLibsTransitional	development/ocaml-modules/ocaml-xen-api-libs-transitional	ocaml_xen-api-libs-transitional
+ocaml_xenLowlevelLibs		development/ocaml-modules/ocaml-xenLowlevelLibs		ocaml_xenLowlevelLibs
+ocaml_xenops			development/ocaml-modules/ocaml-xenops			ocaml_xenops
+ocaml_xenstore			development/ocaml-modules/ocaml-xenstore		ocaml_xenstore
+ocaml_xenstoreClients		development/ocaml-modules/ocaml-xenstore-clients		ocaml_xenstore-clients
+ocaml_xmlm			development/ocaml-modules/xmlm				xmlm
+ocaml_yojson			development/ocaml-modules/yojson			yojson
+ocaml_zed			development/ocaml-modules/zed				zed
+ocamlify			development/tools/ocaml/ocamlify			ocamlify
+ocamlmod			development/tools/ocaml/ocamlmod			ocamlmod
+ocamlscript			development/tools/ocaml/ocamlscript			ocamlscript
+omake				development/tools/ocaml/omake				omake
+opam				development/tools/ocaml/opam				opam
+optcomp				development/ocaml-modules/optcomp			ocaml_optcomp
+smCli				applications/virtualization/xapi/sm-cli			sm-cli
+squeezed			applications/virtualization/xapi/squeezed		squeezed
+utop				development/tools/ocaml/utop				utop
+vhdTool				applications/virtualization/xapi/vhd-tool		vhd-tool
+vncterm				applications/virtualization/xapi/vncterm		vncterm
+xapi				applications/virtualization/xapi/xapi			xapi
+xapiLibvirtStorage		applications/virtualization/xapi/xapi-libvirt-storage	xapi-libvirt-storage
+xapiQuicktest			applications/virtualization/xapi/xapi-quicktest		xapi-quicktest
+xapiStorage			applications/virtualization/xapi/xapi-storage		xapi-storage
+xapiStorageScript		applications/virtualization/xapi/xapi-storage-script	xapi-storage-script
+xcpNetworkd			applications/virtualization/xapi/xcp-networkd		xcp-networkd
+xcpPythonLibs			applications/virtualization/xapi/xcp-python-libs		xcp-python-libs
+xcpRrdd				applications/virtualization/xapi/xcp-rrdd		xcp-rrdd
+xcpSm				applications/virtualization/xapi/xcp-sm			xcp-sm
+xeCreateTemplates		applications/virtualization/xapi/xe-create-templates	xe-create-templates
+xenopsCli			applications/virtualization/xapi/xenops-cli		xenops-cli
+xenopsd				applications/virtualization/xapi/xenopsd		xenopsd
+xenserverCore			applications/virtualization/xapi/xenserver-core		xenserver-core
+xenserverInstallWizard		applications/virtualization/xapi/xenserver-install-wizard	xenserver-install-wizard
+xsconsole			applications/virtualization/xapi/xsconsole		xsconsole
+xsiostat			applications/virtualization/xapi/xsiostat		xsiostat
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0126504a330c..9d82bc735af2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13209,6 +13209,8 @@ let
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
+  xenserver-buildroot = callPackage ../applications/virtualization/xenserver-buildroot { };
+
   xen_4_4_1 = callPackage ../applications/virtualization/xen/4.4.1.nix { };
   xen_4_5_0 = callPackage ../applications/virtualization/xen/4.5.0.nix { };
   xen_4_5_1 = callPackage ../applications/virtualization/xen/4.5.1.nix { };
