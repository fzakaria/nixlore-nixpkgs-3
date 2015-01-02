From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] XAPI (XenServer): init at around 6.5
Date: Fri, 02 Jan 2015 14:10:08 +0000
Message-ID: <5529.patch.909e3866e965@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529/commits/909e3866e96583eab398b9c4c29d3ba59879ca86
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/xapi/blktap/default.nix    |  44 +++++++
 .../xapi/deriving-ocsigen/default.nix         |  33 ++++++
 .../virtualization/xapi/ezlvm/default.nix     |  34 ++++++
 .../virtualization/xapi/ffs/default.nix       |  34 ++++++
 .../virtualization/xapi/forkexecd/default.nix |  44 +++++++
 .../xapi/linux-guest-loader/default.nix       |  35 ++++++
 .../xapi/message-switch/default.nix           |  44 +++++++
 .../xapi/mirage-testvm/default.nix            |  32 +++++
 .../virtualization/xapi/sm-cli/default.nix    |  45 ++++++++
 .../virtualization/xapi/squeezed/default.nix  |  38 ++++++
 .../virtualization/xapi/vhd-tool/default.nix  |  37 ++++++
 .../virtualization/xapi/vncterm/default.nix   |  35 ++++++
 .../xapi/xapi-libvirt-storage/default.nix     |  38 ++++++
 .../xapi/xapi-quicktest/default.nix           |  32 +++++
 .../xapi/xapi-storage-script/default.nix      |  50 ++++++++
 .../xapi/xapi-storage/default.nix             |  47 ++++++++
 .../virtualization/xapi/xapi/default.nix      |  75 ++++++++++++
 .../virtualization/xapi/xapi/ocamlpath.patch  |  13 +++
 .../virtualization/xapi/xapi/version.patch    |  30 +++++
 .../xapi/xcp-networkd/default.nix             |  52 +++++++++
 .../xapi/xcp-python-libs/default.nix          |  36 ++++++
 .../virtualization/xapi/xcp-rrdd/default.nix  |  36 ++++++
 .../virtualization/xapi/xcp-sm/default.nix    |  48 ++++++++
 .../xapi/xe-create-templates/default.nix      |  45 ++++++++
 .../xapi/xenops-cli/default.nix               |  34 ++++++
 .../virtualization/xapi/xenopsd/default.nix   |  71 ++++++++++++
 .../xapi/xenserver-core/default.nix           |  28 +++++
 .../xapi/xenserver-install-wizard/default.nix |  29 +++++
 .../virtualization/xapi/xsconsole/default.nix |  34 ++++++
 .../xapi/xsconsole/install.patch              |  17 +++
 .../virtualization/xapi/xsiostat/default.nix  |  30 +++++
 pkgs/top-level/all-packages.nix               | 109 ++++++++++++++++++
 32 files changed, 1309 insertions(+)
 create mode 100644 pkgs/applications/virtualization/xapi/blktap/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/deriving-ocsigen/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/ezlvm/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/ffs/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/forkexecd/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/linux-guest-loader/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/message-switch/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/mirage-testvm/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/sm-cli/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/squeezed/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/vhd-tool/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/vncterm/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xapi-libvirt-storage/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xapi-quicktest/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xapi-storage-script/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xapi-storage/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xapi/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xapi/ocamlpath.patch
 create mode 100644 pkgs/applications/virtualization/xapi/xapi/version.patch
 create mode 100644 pkgs/applications/virtualization/xapi/xcp-networkd/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xcp-python-libs/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xcp-rrdd/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xcp-sm/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xe-create-templates/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xenops-cli/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xenopsd/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xenserver-core/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xenserver-install-wizard/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xsconsole/default.nix
 create mode 100644 pkgs/applications/virtualization/xapi/xsconsole/install.patch
 create mode 100644 pkgs/applications/virtualization/xapi/xsiostat/default.nix

diff --git a/pkgs/applications/virtualization/xapi/blktap/default.nix b/pkgs/applications/virtualization/xapi/blktap/default.nix
new file mode 100644
index 000000000000..00a893ff9745
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/blktap/default.nix
@@ -0,0 +1,44 @@
+{stdenv, fetchurl, autoconf, automake, libaio, libtool, libuuid, openssl, xen}:
+
+stdenv.mkDerivation {
+  name = "blktap-0.9.3-pre001";
+  version = "0.9.3-pre001";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/blktap/archive/fe874dbc0a4df6392907c35fcbd345e146eefdd7/blktap-0.9.3.fe874d.tar.gz";
+    sha256 = "05n50x48p6qrddk4h9n37ay844zi5almi4a6qc32afmwdzz8yw8m";
+  };
+
+  buildInputs = [ autoconf automake libaio libtool libuuid openssl xen ];
+
+  configurePhase = ''
+    sh autogen.sh
+    ./configure --prefix $out/lib/blktap
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+
+  installPhase = ''
+    mkdir -p $out/lib/blktap
+    mkdir -p $out/lib/blktap/lib
+    mkdir -p $out/lib/blktap/sbin
+    mkdir -p $out/lib/blktap/bin
+    mkdir -p $out/lib/blktap/include/blktap
+    mkdir -p $out/lib/blktap/include/vhd
+    mkdir -p $out/lib/blktap/libexec
+    mkdir -p $out/lib/blktap/etc/udev/rules.d
+
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/blktap;
+    description = "Enhanced version of tapdisk";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/deriving-ocsigen/default.nix b/pkgs/applications/virtualization/xapi/deriving-ocsigen/default.nix
new file mode 100644
index 000000000000..7b7924060b7e
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/deriving-ocsigen/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib}:
+
+stdenv.mkDerivation {
+  name = "deriving-ocsigen-0.3c";
+  version = "0.3c";
+
+  src = fetchurl {
+    url = "http://ocsigen.org/download/deriving-ocsigen-0.3c.tar.gz";
+    sha256 = "1iwlp8f5wgm9caklfm032rp3cbn1zdv21cy9cp6gybkggdj7wvpb";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install
+    '';
+
+  meta = {
+    homepage = http://ocsigen.org;
+    description = "Extension to OCaml for deriving functions from type declarations";
+    license = stdenv.lib.licenses.mit;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/ezlvm/default.nix b/pkgs/applications/virtualization/xapi/ezlvm/default.nix
new file mode 100644
index 000000000000..462ec7e17947
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/ezlvm/default.nix
@@ -0,0 +1,34 @@
+{stdenv, fetchurl, ocaml, ocamlscript, xapi-storage, camlp4, cmdliner, findlib, ounit, re, uri, rpc}:
+
+stdenv.mkDerivation {
+  name = "ezlvm-0.3";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ezlvm/archive/v0.3/ezlvm-0.3.tar.gz";
+    sha256 = "00szpv5r68cva2mc9qar6q7d9ngvnkpnfib8gw3ac3jw0l6asnpc";
+  };
+
+  buildInputs = [ ocaml ocamlscript xapi-storage camlp4 cmdliner findlib ounit re uri rpc ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    ./volume/SR.ls --help=groff
+    '';
+
+  installPhase = ''
+    cd volume
+    DESTDIR=$out SCRIPTDIR=/libexec/xapi-storage-script/volume/org.xen.xcp.storage.ezlvm make install
+    cd ../datapath
+    DESTDIR=$out SCRIPTDIR=/libexec/xapi-storage-script/datapath/block make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ezlvm;
+    description = "Simple LVM storage adapter for xapi";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/ffs/default.nix b/pkgs/applications/virtualization/xapi/ffs/default.nix
new file mode 100644
index 000000000000..72d50f3627f3
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/ffs/default.nix
@@ -0,0 +1,34 @@
+{stdenv, fetchurl, ocaml, ocamlscript, xapi-storage, cmdliner, cohttp, cstruct, findlib, re, rpc, xcp-idl}:
+
+stdenv.mkDerivation {
+  name = "ffs-0.10.0";
+  version = "0.10.0";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ffs/archive/v0.10.0/ffs-0.10.0.tar.gz";
+    sha256 = "0mf968qc55x0bffrmzr0vx8w6yam10n6pmimaw1qsrcgisf4x4m0";
+  };
+
+  buildInputs = [ ocaml ocamlscript xapi-storage cmdliner cohttp cstruct findlib re rpc xcp-idl ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    ./volume/SR.ls --help=groff
+    '';
+
+  installPhase = ''
+    cd volume
+    DESTDIR=$out SCRIPTDIR=/libexec/xapi-storage-script/volume/org.xen.xcp.storage.ffs make install
+    cd ../datapath
+    DESTDIR=$out SCRIPTDIR=/libexec/xapi-storage-script/datapath/file make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ffs;
+    description = "Simple flat file storage manager for the xapi toolstack";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/forkexecd/default.nix b/pkgs/applications/virtualization/xapi/forkexecd/default.nix
new file mode 100644
index 000000000000..b591e239c7f2
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/forkexecd/default.nix
@@ -0,0 +1,44 @@
+{stdenv, xenserver-buildroot, fetchurl, ocaml, fd-send-recv, cmdliner, findlib, re, rpc, stdext, uuidm, xcp-idl, uri, cohttp, message-switch, xcp-inventory}:
+
+stdenv.mkDerivation {
+  name = "forkexecd-0.9.2";
+  version = "0.9.2";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/forkexecd/archive/0.9.2/forkexecd-0.9.2.tar.gz";
+    sha256 = "0f287brfs7g26myd6dvdb0pjyixfkkgs5wv83ljaxw41402pk1l0";
+  };
+
+  buildInputs = [ ocaml fd-send-recv findlib re stdext uri cohttp message-switch xcp-inventory ];
+
+  propagatedBuildInputs = [ cmdliner rpc uuidm xcp-idl ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/forkexecd-init forkexecd-init
+    ocaml setup.ml -configure
+    '';
+
+  buildPhase = ''
+    ocaml setup.ml -build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    ocaml setup.ml -install
+
+    mkdir -p $out/sbin
+    install fe_main.native $out/sbin/forkexecd
+    install fe_cli.native $out/sbin/forkexecd-cli
+    mkdir -p $out/etc/init.d
+    install -m 0755 forkexecd-init $out/etc/init.d/forkexecd
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/forkexecd;
+    description = "A subprocess management service";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/linux-guest-loader/default.nix b/pkgs/applications/virtualization/xapi/linux-guest-loader/default.nix
new file mode 100644
index 000000000000..d193af6a3344
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/linux-guest-loader/default.nix
@@ -0,0 +1,35 @@
+{stdenv, fetchurl, xcp-python-libs, python, setuptools}:
+
+stdenv.mkDerivation {
+  name = "linux-guest-loader-1.9.0";
+  version = "1.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/xenserver/linux-guest-loader/archive/v1.9.0/linux-guest-loader-1.9.0.tar.gz";
+    sha256 = "15n521p56r6dv3q99hlpx90qjnppj6hk2kccpnrbs3cmyy0a2y7g";
+  };
+
+  buildInputs = [ xcp-python-libs python setuptools ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    python setup.py build
+    '';
+
+
+  installPhase = ''
+    python setup.py install -O1 --skip-build --prefix $out
+    #TODO: proplery wrap python script
+    mv $out/bin/eliloader.py $out/bin/eliloader
+    rm -rf $out/lib/${python.libPrefix}/site-packages/*-py*.egg-info
+    '';
+
+  meta = {
+    homepage = https://github.com/xenserver/linux-guest-loader;
+    description = "Bootloader for EL-based distributions that support Xen";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/message-switch/default.nix b/pkgs/applications/virtualization/xapi/message-switch/default.nix
new file mode 100644
index 000000000000..b393d8834c43
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/message-switch/default.nix
@@ -0,0 +1,44 @@
+{stdenv, xenserver-buildroot, fetchurl, ocaml, async, camlp4, cmdliner, cohttp, findlib, re, rpc, lwt, libev}:
+
+stdenv.mkDerivation {
+  name = "message-switch-0.10.4";
+  version = "0.10.4";
+
+  src = fetchurl {
+    url = "https://github.com/djs55/message-switch/archive/v0.10.4/message-switch-0.10.4.tar.gz";
+    sha256 = "172asdvdz1dbsxr0k78qam7caj5119g8c60w4fwz60hz8l8c2bm6";
+  };
+
+  buildInputs = [ ocaml async camlp4 cmdliner findlib re rpc lwt libev ];
+
+  propagatedBuildInputs = [ cohttp ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/message-switch-init message-switch-init
+    ocaml setup.ml -configure
+    '';
+
+  buildPhase = ''
+    ocaml setup.ml -build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    ocaml setup.ml -install
+
+    mkdir -p $out/sbin
+    install switch_main.native $out/sbin/message-switch
+    install main.native $out/sbin/message-cli
+    mkdir -p $out/etc/init.d
+    install -m 0755 message-switch-init $out/etc/init.d/message-switch
+    '';
+
+  meta = {
+    homepage = https://github.com/djs55/message-switch;
+    description = "A store and forward message switch";
+    license = stdenv.lib.licenses.bsd2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/mirage-testvm/default.nix b/pkgs/applications/virtualization/xapi/mirage-testvm/default.nix
new file mode 100644
index 000000000000..8523cffedf1e
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/mirage-testvm/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, ocaml, camlp4, cohttp, cstruct, evtchn, findlib, gnt, io-page, ipaddr, lwt, mirage-block-xen, mirage-clock-xen, mirage-console-xen, mirage-types, mirage-xen, rpc, shared-memory-ring, testvmlib, vchan, xenstore, xenstore-clients}:
+
+stdenv.mkDerivation {
+  name = "mirage-testvm-0.2";
+  version = "0.2";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/xen-testvm/archive/v0.2/mirage-testvm-0.2.tar.gz";
+    sha256 = "0sjhr0064hbas8ygz83hg2850gy6zwk10n8g3rjiwg48jh888gnd";
+  };
+
+  buildInputs = [ ocaml camlp4 cohttp cstruct evtchn findlib gnt io-page ipaddr lwt mirage-block-xen mirage-clock-xen mirage-console-xen mirage-types mirage-xen rpc shared-memory-ring testvmlib vchan xenstore xenstore-clients ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    ./manual-build.sh
+    '';
+
+  installPhase = ''
+    mkdir -p $out/boot/guest
+    cp mir-test.xen $out/boot/guest/mirage-testvm.xen
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/xen-testvm;
+    description = "Simple Mirage test VM";
+    license = stdenv.lib.licenses.isc;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/sm-cli/default.nix b/pkgs/applications/virtualization/xapi/sm-cli/default.nix
new file mode 100644
index 000000000000..504b4f82b06e
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/sm-cli/default.nix
@@ -0,0 +1,45 @@
+{stdenv, fetchurl, ocaml, cmdliner, findlib, obuild, re, rpc, xcp-idl, xcp-inventory, uri, sexplib, message-switch, fd-send-recv, cohttp}:
+
+stdenv.mkDerivation {
+  name = "sm-cli-0.9.4";
+  version = "0.9.4";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/sm-cli/archive/0.9.4/sm-cli-0.9.4.tar.gz";
+    sha256 = "0y0sr8m5h1y65mm35ism4c9c9v0v0abcqkzd6g9hi6wakm8l7laa";
+  };
+
+  buildInputs = [ ocaml cmdliner findlib obuild re rpc xcp-idl xcp-inventory uri sexplib message-switch fd-send-recv cohttp ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    cat << EOF >> findlib.conf
+    destdir="$OCAMLFIND_DESTDIR"
+    path="$OCAMLPATH"
+    ldconf="ignore"
+    ocamlc="ocamlc.opt"
+    ocamlopt="ocamlopt.opt"
+    ocamldep="ocamldep.opt"
+    ocamldoc="ocamldoc.opt"
+    EOF
+    export OCAMLFIND_CONF=`pwd`/findlib.conf
+
+    make
+    '';
+
+  #createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    install dist/build/sm-cli/sm-cli $out/sbin/sm-cli
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/sm-cli;
+    description = "CLI for xapi toolstack storage managers";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/squeezed/default.nix b/pkgs/applications/virtualization/xapi/squeezed/default.nix
new file mode 100644
index 000000000000..9cfff32eb2cc
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/squeezed/default.nix
@@ -0,0 +1,38 @@
+{stdenv, xenserver-buildroot, fetchurl, ocaml, xen, cmdliner, findlib, re, rpc, stdext, uuidm, xcp-idl, xenstore, xenstore-clients, uri, cohttp, message-switch, xcp-inventory, lwt}:
+
+stdenv.mkDerivation {
+  name = "squeezed-0.10.6";
+  version = "0.10.6";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/squeezed/archive/0.10.6/squeezed-0.10.6.tar.gz";
+    sha256 = "0gpjr39a6njnvqw3f7ivflk4dab0qzcrzr6jvjnmbibcrqdsajqs";
+  };
+
+  buildInputs = [ ocaml cmdliner findlib re rpc stdext uuidm xcp-idl xenstore xenstore-clients uri cohttp message-switch xcp-inventory lwt xen ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/squeezed-init squeezed-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/squeezed-conf squeezed-conf
+    ./configure --prefix $out --destdir $out
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  installPhase = ''
+    mkdir -p $out/sbin $out/etc $out/init.d
+    install -D -m 0755 squeezed.native $out/sbin/squeezed
+    install -D -m 0755 squeezed-init $out/etc/init.d/squeezed
+    install -D -m 0644 squeezed-conf $out/etc/squeezed.conf
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/squeezed;
+    description = "Memory ballooning daemon for the xapi toolstack";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/vhd-tool/default.nix b/pkgs/applications/virtualization/xapi/vhd-tool/default.nix
new file mode 100644
index 000000000000..90856caeaa1a
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/vhd-tool/default.nix
@@ -0,0 +1,37 @@
+{stdenv, xenserver-buildroot, fetchurl, ocaml, cmdliner, findlib, io-page, lwt, nbd, sha, tapctl, tar, vhd, xcp-idl, xenstore, xenstore-clients, uri, cohttp, re, message-switch, xcp-inventory, libev}:
+
+stdenv.mkDerivation {
+  name = "vhd-tool-0.7.5";
+  version = "0.7.5";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/vhd-tool/archive/v0.7.5/vhd-tool-0.7.5.tar.gz";
+    sha256 = "0kqkfm24fm70mg0sdj4rhyvk5vfs51638p0vljjbm037rxbg3h9a";
+  };
+
+  buildInputs = [ ocaml cmdliner findlib io-page lwt nbd sha tapctl tar vhd xcp-idl xenstore xenstore-clients uri cohttp re message-switch xcp-inventory libev ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/vhd-tool-sparse_dd-conf vhd-tool-sparse_dd-conf
+    ./configure --bindir $out/bin --libexecdir $out/libexec/xapi --etcdir $out/etc
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/libexec/xapi
+    mkdir -p $out/etc
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/vhd-tool;
+    description = "Command-line tools for manipulating and streaming .vhd format files";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/vncterm/default.nix b/pkgs/applications/virtualization/xapi/vncterm/default.nix
new file mode 100644
index 000000000000..f127e56e99a2
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/vncterm/default.nix
@@ -0,0 +1,35 @@
+{stdenv, fetchurl, xenserver-buildroot, xen}:
+
+stdenv.mkDerivation {
+  name = "vncterm-0.9.0";
+  version = "0.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/xenserver/vncterm/archive/0.9.0/vncterm-0.9.0.tar.gz";
+    sha256 = "0kvng5iqfmi7m9q08h16g4x4niv6389bzl6jds38rf19zxrr0i1y";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/vncterm-1-fix-build" ];
+
+  buildInputs = [ xen ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make
+    '';
+
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    cp vncterm $out/bin/
+    '';
+
+  meta = {
+    homepage = https://github.com/xenserver/vncterm;
+    description = "TTY to VNC utility";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xapi-libvirt-storage/default.nix b/pkgs/applications/virtualization/xapi/xapi-libvirt-storage/default.nix
new file mode 100644
index 000000000000..455eae2ae0f2
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xapi-libvirt-storage/default.nix
@@ -0,0 +1,38 @@
+{stdenv, xenserver-buildroot, fetchurl, libvirt, ocaml, cmdliner, cohttp, findlib, libvirt, re, rpc, xcp-idl, message-switch, fd-send-recv, xcp-inventory}:
+
+stdenv.mkDerivation {
+  name = "xapi-libvirt-storage-0.9.8";
+  version = "0.9.8";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xapi-libvirt-storage/archive/0.9.8/xapi-libvirt-storage-0.9.8.tar.gz";
+    sha256 = "10qpbczvr03dc566zvnfrfqsc8zmxdg938r8da90428zscz52s1v";
+  };
+
+  buildInputs = [ libvirt ocaml cmdliner cohttp findlib libvirt re rpc xcp-idl message-switch fd-send-recv xcp-inventory ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xapi-libvirt-storage-init xapi-libvirt-storage-init
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  #createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    install main.native $out/sbin/xapi-libvirt-storage
+    mkdir -p $out/etc/init.d
+    install -m 0755 xapi-libvirt-storage-init $out/etc/init.d/xapi-libvirt-storage
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xapi-libvirt-storage/archive/0.9.8.tar.gz;
+    description = "Allows the manipulation of libvirt storage pools and volumes via xapi";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xapi-quicktest/default.nix b/pkgs/applications/virtualization/xapi/xapi-quicktest/default.nix
new file mode 100644
index 000000000000..457cd0302886
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xapi-quicktest/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, ocaml, camlp4, cmdliner, evtchn, findlib, gnt, ipaddr, lwt, testvmlib, vchan, xen-api-client, xenstore, xenstore-clients, mirage-types, libev, xen}:
+
+stdenv.mkDerivation {
+  name = "xapi-quicktest-0.0.0";
+  version = "0.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/quicktest/archive/v0.0.0/xapi-quicktest-0.0.0.tar.gz";
+    sha256 = "1d7bfcglp7w5p3w85m54n8j1p0dfvjydpnsgdb4f0vji46bq2apv";
+  };
+
+  buildInputs = [ ocaml camlp4 cmdliner evtchn findlib gnt ipaddr lwt testvmlib vchan xen-api-client xenstore xenstore-clients mirage-types libev xen ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make
+    '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp quicktest.native $out/bin
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/quicktest;
+    description = "Simple xapi-project test suite";
+    license = stdenv.lib.licenses.isc;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xapi-storage-script/default.nix b/pkgs/applications/virtualization/xapi/xapi-storage-script/default.nix
new file mode 100644
index 000000000000..8106c0333c20
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xapi-storage-script/default.nix
@@ -0,0 +1,50 @@
+{stdenv, xenserver-buildroot, fetchurl, message-switch, ocaml, xapiStorage, async-inotify, camlp4, findlib, rpc, xcp-idl, fd-send-recv, xcp-inventory}:
+
+stdenv.mkDerivation {
+  name = "xapi-storage-script-0.1.2";
+  version = "0.1.2";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xapi-storage-script/archive/v0.1.2/xapi-storage-script-0.1.2.tar.gz";
+    sha256 = "17why2kaln0cap81a46p1d84ayk25q47xxhisp1vh6pwyf8s7vi5";
+  };
+
+  buildInputs = [ message-switch ocaml xapi-storage async-inotify camlp4 findlib rpc xcp-idl fd-send-recv xcp-inventory ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xapi-storage-script-init xapi-storage-script-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xapi-storage-script-conf.in xapi-storage-script-conf.in
+    '';
+
+  buildPhase = ''
+    make
+    mv main.native xapi-storage-script
+    ./xapi-storage-script --help=groff > xapi-storage-script.1
+    sed -e "s|@LIBEXECDIR@|libexec|g" xapi-storage-script-conf.in > xapi-storage-script.conf
+    '';
+
+  #createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    install -m 0755 xapi-storage-script $out/sbin/xapi-storage-script
+    mkdir -p $out/etc/init.d
+    install -m 0755 xapi-storage-script-init $out/etc/init.d/xapi-storage-script
+    mkdir -p $out/libexec/xapi-storage-script
+    mkdir -p $out/libexec/xapi-storage-script/volume
+    mkdir -p $out/libexec/xapi-storage-script/datapath
+    mkdir -p $out/etc
+    install -m 0644 xapi-storage-script.conf $out/etc/xapi-storage-script.conf
+    mkdir -p $out/share/man/man2
+    install -m 0644 xapi-storage-script.1 $out/share/man/man2/xapi-storage-script.1
+    gzip $out/share/man/man2/xapi-storage-script.1
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xapi-storage-script;
+    description = "Xapi storage script plugin server";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xapi-storage/default.nix b/pkgs/applications/virtualization/xapi/xapi-storage/default.nix
new file mode 100644
index 000000000000..4a02fd7873e2
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xapi-storage/default.nix
@@ -0,0 +1,47 @@
+{stdenv, xenserver-buildroot, fetchurl, ocaml, cmdliner, cow, findlib, rpc, xmlm, python, setuptools}:
+
+stdenv.mkDerivation {
+  name = "xapi-storage-0.1.1";
+  version = "0.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/djs55/xapi-storage/archive/v0.1.1/xapi-storage-0.1.1.tar.gz";
+    sha256 = "0z008sdj1nd4rfk39zzrv2p2pg5z94bglrj4gfdx6qwm13f2h5dm";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xapi-storage.patch" ];
+
+  buildInputs = [ ocaml cow findlib rpc xmlm python setuptools ];
+
+  propagatedBuildInputs = [ cmdliner ];
+
+  configurePhase = ''
+    make
+    cd ocaml
+    ocaml setup.ml -configure --prefix $out \
+          --destdir $out
+    '';
+
+  buildPhase = ''
+    ocaml setup.ml -build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export DESTDIR=$out
+    ocaml setup.ml -install
+
+    cd ../python
+    mkdir -p $out/lib/${python.libPrefix}/site-packages/xapi
+    cp __init__.py xapi.py d.py v.py p.py $out/lib/${python.libPrefix}/site-packages/xapi
+    '';
+
+  meta = {
+    homepage = https://github.com/djs55/xapi-storage;
+    description = "Xapi storage interface";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xapi/default.nix b/pkgs/applications/virtualization/xapi/xapi/default.nix
new file mode 100644
index 000000000000..53479f9a80f6
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xapi/default.nix
@@ -0,0 +1,75 @@
+{stdenv, xenserver-buildroot, fetchurl, forkexecd, libffi, libuuid, message-switch, ocaml, omake, pam, python, tetex, utop, xen, zlib, camlp4, cdrom, cmdliner, fd-send-recv, findlib, nbd, netdev, oclock, opasswd, ounit, rpc, rrdd-plugin, ssl, stdext, tapctl, tar, xcp-idl, xcp-inventory, xcp-rrd, xen-api-client, xen-api-libs-transitional, xenstore, xenstore-clients, uri, re, cohttp, libev}:
+
+stdenv.mkDerivation {
+  name = "xapi-1.9.58";
+  version = "1.9.58";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xen-api/archive/v1.9.58/xen-api-1.9.58.tar.gz";
+    sha256 = "04qr7sa9d21i4ji82v7zy7a37m1n7nx0fww4y8iqqig2k9nxbmcd";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xen-api-sm-path-fix.patch" ./ocamlpath.patch ./version.patch ];
+
+  buildInputs = [ forkexecd libffi libuuid message-switch ocaml omake pam python tetex utop zlib camlp4 cdrom cmdliner fd-send-recv findlib nbd netdev oclock opasswd ounit rpc rrdd-plugin ssl stdext tapctl tar xcp-idl xcp-inventory xcp-rrd xen-api-client xen-api-libs-transitional xenstore xenstore-clients uri re cohttp xen libev ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xen-api-xapi-conf.in xen-api-xapi-conf.in
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xen-api-init xen-api-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xen-api-xapissl xen-api-xapissl
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xen-api-db-conf xen-api-db-conf
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xen-api-pam xen-api-pam
+
+    sh configure --bindir=$out/bin --etcdir=$out/etc --libexecdir=$out/libexec/xapi --xapiconf=$out/etc/xapi.conf --hooksdir=$out/etc/xapi/hook-scripts --sharedir=$out/usr/share/xapi --plugindir=$out/lib/xapi/plugins --optdir=$out/lib/xapi --disable-tests
+    '';
+
+  buildPhase = ''
+    #export XEN_ROOT=${xen}
+    #export DESTDIR=$out
+    make
+
+    sed -e "s|@LIBEXECDIR@|libexec|g" xen-api-xapi-conf.in > xen-api-xapi-conf
+    sed -i -e "s|@LIBDIR@|lib|g" xen-api-xapi-conf
+    '';
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    install -m 0755 ocaml/xapi/xapi.opt $out/sbin/xapi
+    mkdir -p $out/etc/pam.d
+    install -m 0644 xen-api-pam $out/etc/pam.d/xapi
+    mkdir -p $out/etc/init.d
+    install -m 0755 xen-api-init $out/etc/init.d/xapi
+    mkdir -p $out/libexec/xapi
+    install -m 0755 xen-api-xapissl $out/libexec/xapi/xapissl
+    install -m 0755 scripts/update-mh-info $out/libexec/xapi/update-mh-info
+    mkdir -p $out/etc/xapi
+    install -m 0644 xen-api-xapi-conf $out/etc/xapi.conf
+    install -m 0644 xen-api-db-conf $out/etc/xapi/db.conf
+
+    mkdir -p $out/bin
+    install -m 0755 ocaml/xe-cli/xe.opt $out/bin/xe
+    mkdir -p $out/etc/bash_completion.d
+    install -m 0755 ocaml/xe-cli/bash-completion $out/etc/bash_completion.d/xe
+
+    mkdir -p $out/var/lib/xapi
+    mkdir -p $out/etc/xapi/hook-scripts
+
+    mkdir -p $out/etc/xcp
+    echo master > $out/etc/xcp/pool.conf
+
+    mkdir -p $out/usr/share/xapi/packages/iso
+
+    mkdir -p $out/lib/${python.libPrefix}/site-packages
+    install -m 0644 scripts/examples/python/XenAPI.py $out/lib/${python.libPrefix}/site-packages
+    install -m 0644 scripts/examples/python/XenAPIPlugin.py $out/lib/${python.libPrefix}/site-packages
+    install -m 0644 scripts/udhcpd.skel $out/etc/xcp/udhcpd.skel
+    '';
+
+  meta = {
+    homepage = http://www.xen.org;
+    description = "Xen toolstack for XCP";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xapi/ocamlpath.patch b/pkgs/applications/virtualization/xapi/xapi/ocamlpath.patch
new file mode 100644
index 000000000000..3ca8fa89d5ed
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xapi/ocamlpath.patch
@@ -0,0 +1,13 @@
+diff -uNr xen-api-1.9.57/Makefile xen-api-1.9.57-new/Makefile
+--- xen-api-1.9.57/Makefile	2015-01-02 01:38:52.375556845 +0100
++++ xen-api-1.9.57-new/Makefile	2015-01-02 01:39:49.590203555 +0100
+@@ -25,7 +25,7 @@
+ 
+ include config.mk
+ 
+-OCAMLPATH=
++#OCAMLPATH=
+ EXTRA_INSTALL_PATH=
+ 
+ export ETCDIR OPTDIR PLUGINDIR HOOKSDIR INVENTORY VARPATCHDIR LIBEXECDIR XAPICONF SCRIPTSDIR SHAREDIR WEBDIR XHADIR BINDIR SBINDIR UDEVDIR OCAMLPATH EXTRA_INSTALL_PATH
+Binary files xen-api-1.9.57/.Makefile.swp and xen-api-1.9.57-new/.Makefile.swp differ
diff --git a/pkgs/applications/virtualization/xapi/xapi/version.patch b/pkgs/applications/virtualization/xapi/xapi/version.patch
new file mode 100644
index 000000000000..5f9f91ad5fdf
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xapi/version.patch
@@ -0,0 +1,30 @@
+diff -uNr xen-api-1.9.57/Makefile xen-api-1.9.57-new/Makefile
+--- xen-api-1.9.57/Makefile	2014-10-23 19:13:54.000000000 +0200
++++ xen-api-1.9.57-new/Makefile	2015-01-01 21:56:32.632127983 +0100
+@@ -119,18 +119,18 @@
+ .PHONY: version
+ version:
+ 	@printf "(* This file is autogenerated.  Grep for e17512ce-ba7c-11df-887b-0026b9799147 (random uuid) to see where it comes from. ;o) *) \n \
+-	let git_id = \"$(shell git show-ref --head | grep -E ' HEAD$$' | cut -f 1 -d ' ')\" \n \
+-	let hostname = \"$(shell hostname)\" \n \
+-	let date = \"$(shell date -u +%Y-%m-%d)\" \n \
++	let git_id = \"1234567890\" \n \
++	let hostname = \"nixos\" \n \
++	let date = \"2000-01-01\" \n \
+ 	let product_version () = Inventory.lookup ~default:\"\" \"PRODUCT_VERSION\" \n \
+ 	let product_version_text () = Inventory.lookup ~default:\"\" \"PRODUCT_VERSION_TEXT\" \n \
+ 	let product_version_text_short () = Inventory.lookup ~default:\"\" \"PRODUCT_VERSION_TEXT_SHORT\" \n \
+-	let platform_name = \"$(PLATFORM_NAME)\" \n \
+-	let platform_version = \"$(PLATFORM_VERSION)\" \n \
++	let platform_name = \"nixos\" \n \
++	let platform_version = \"1\" \n \
+ 	let product_brand () = Inventory.lookup ~default:\"\" \"PRODUCT_BRAND\" \n \
+-	let build_number () = Inventory.lookup ~default:\"$(BUILD_NUMBER)\" \"BUILD_NUMBER\" \n \
+-	let xapi_version_major = $(shell cut -d. -f1 VERSION) \n \
+-	let xapi_version_minor = $(shell cut -d. -f2 VERSION) \n" \
++	let build_number () = Inventory.lookup ~default:\"1\" \"BUILD_NUMBER\" \n \
++	let xapi_version_major = 1 \n \
++	let xapi_version_minor = 0 \n" \
+ 	> ocaml/util/version.ml
+ 
+ .PHONY: clean
diff --git a/pkgs/applications/virtualization/xapi/xcp-networkd/default.nix b/pkgs/applications/virtualization/xapi/xcp-networkd/default.nix
new file mode 100644
index 000000000000..8cbbd624ac56
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xcp-networkd/default.nix
@@ -0,0 +1,52 @@
+{stdenv, xenserver-buildroot, fetchurl, makeWrapper, forkexecd, libffi, ocaml, findlib, netlink, ounit, rpc, stdext, xcp-idl, xcp-inventory, xen-api-client, xen-api-libs-transitional, uri, re, cohttp, message-switch, libnl}:
+
+stdenv.mkDerivation {
+  name = "xcp-networkd-0.9.5";
+  version = "0.9.5";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xcp-networkd/archive/v0.9.5/xcp-networkd-0.9.5.tar.gz";
+    sha256 = "0gl61621fv4gdcrfb9i94sbjb1znz4h5zwv3ib5v7b5kl2fpav8x";
+  };
+
+  buildInputs = [ makeWrapper forkexecd libffi ocaml findlib netlink ounit rpc stdext xcp-idl xcp-inventory xen-api-client xen-api-libs-transitional uri re cohttp message-switch libnl];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-networkd-init xcp-networkd-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-networkd-conf xcp-networkd-conf
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-networkd-network-conf xcp-networkd-network-conf
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-networkd-bridge-conf xcp-networkd-bridge-conf
+    '';
+
+  buildPhase = ''
+    export LD_LIBRARY_PATH=${libnl}/lib
+    make
+    '';
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    mkdir -p $out/bin
+    make install DESTDIR=$out BINDIR=/bin SBINDIR=/sbin
+    mkdir -p $out/etc/init.d
+    install -m 0755 xcp-networkd-init $out/etc/init.d/xcp-networkd
+    mkdir -p $out/etc/xcp
+    install -m 0644 xcp-networkd-network-conf $out/etc/xcp/network.conf
+    install -m 0644 xcp-networkd-conf $out/etc/xcp-networkd.conf
+    mkdir -p $out/etc/modprobe.d
+    install -m 0644 xcp-networkd-bridge-conf $out/etc/modprobe.d/bridge.conf
+    mkdir -p $out/share/man/man1
+    cp xcp-networkd.1 $out/share/man/man1/xcp-networkd.1
+    gzip $out/share/man/man1/xcp-networkd.1
+
+    wrapProgram $out/sbin/xcp-networkd \
+        --prefix LD_LIBRARY_PATH ":" "${libnl}/lib"
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xcp-networkd;
+    description = "Simple host network management service for the xapi toolstack";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xcp-python-libs/default.nix b/pkgs/applications/virtualization/xapi/xcp-python-libs/default.nix
new file mode 100644
index 000000000000..350aea171d11
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xcp-python-libs/default.nix
@@ -0,0 +1,36 @@
+{stdenv, fetchurl, python, setuptools}:
+
+stdenv.mkDerivation {
+  name = "xcp-python-libs-1.9.0";
+  version = "1.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/xenserver/python-libs/archive/v1.9.0/xcp-python-libs-1.9.0.tar.gz";
+    sha256 = "1a2xzgb6abmk45m2h9vya49jg4njzr03wsqrwlhvnhg1g4lrffcq";
+  };
+
+  buildInputs = [ python setuptools ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    mkdir -p xcp
+    cp *.py xcp
+    cp -r net xcp
+    python setup.py build
+    '';
+
+
+  installPhase = ''
+    python setup.py install -O2 --skip-build --prefix $out
+    rm -rf $out/lib/${python.libPrefix}/site-packages/*-py*.egg-info
+    '';
+
+  meta = {
+    homepage = https://github.com/xenserver/python-libs;
+    description = "Common XenServer Python classes";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xcp-rrdd/default.nix b/pkgs/applications/virtualization/xapi/xcp-rrdd/default.nix
new file mode 100644
index 000000000000..616db2f94832
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xcp-rrdd/default.nix
@@ -0,0 +1,36 @@
+{stdenv, xenserver-buildroot, fetchurl, forkexecd, ocaml, xen, camlp4, findlib, oclock, rpc, rrd-transport, xcp-idl, xcp-inventory, xcp-rrd, xen-api-libs-transitional, xenops, uri, re, cohttp, message-switch, xenstore-clients, xenstore, libev}:
+
+stdenv.mkDerivation {
+  name = "xcp-rrdd-0.9.9";
+  version = "0.9.9";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xcp-rrdd/archive/v0.9.9/xcp-rrdd-0.9.9.tar.gz";
+    sha256 = "0zl0px7lmnxcz7344qdq7apz0hsjc07gif67jfsmgp04mmwr3kn0";
+  };
+
+  buildInputs = [ forkexecd ocaml camlp4 findlib oclock rpc rrd-transport xcp-idl xcp-inventory xcp-rrd xen-api-libs-transitional xenops uri re cohttp message-switch xenstore-clients xenstore xen libev ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-rrdd-init xcp-rrdd-init
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    make install DESTDIR=$out SBINDIR=/sbin
+    mkdir -p $out/etc/init.d
+    install -m 0755 xcp-rrdd-init $out/etc/init.d/xcp-rrdd
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xcp-rrdd;
+    description = "Statistics gathering daemon for the xapi toolstack";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xcp-sm/default.nix b/pkgs/applications/virtualization/xapi/xcp-sm/default.nix
new file mode 100644
index 000000000000..8716b8a197f4
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xcp-sm/default.nix
@@ -0,0 +1,48 @@
+{stdenv, xenserver-buildroot, fetchurl, pylint, swig, xen, xapi, python, mock}:
+
+stdenv.mkDerivation {
+  name = "xcp-sm-0.9.8.7b9e69";
+  version = "0.9.8.7b9e69";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/sm/archive/7b9e693d3759f053869d641cc10cc0ed4234bbcc/sm-0.9.8.7b9e69.tar.gz";
+    sha256 = "1pns5mdqj3sillrag002pjvhrrs8zxagp0ksnmn532w8v8racshb";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-sm-initiator-name.patch" "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-sm-pidof-path.patch" "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-sm-path-fix.patch" "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-sm-pylint-fix.patch" "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-sm-scsi-id-path.patch" ];
+
+  buildInputs = [ pylint swig xen xapi python mock ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-mpath-scsidev-rules xcp-mpath-scsidev-rules
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xcp-mpath-scsidev-script xcp-mpath-scsidev-script
+
+    sed -ie "s|@LIBDIR@|lib|g" drivers/SR.py
+    sed -ie "s|@LIBDIR@|lib|g" drivers/blktap2.py
+    sed -ie "s|@LIBDIR@|lib|g" drivers/vhdutil.py
+
+    #TODO: Fix missing python packages, which are not passed in correctly from Xen.
+    #HACK: Hack to overwrite errors detected by pylint.
+    substituteInPlace Makefile --replace "exit 1" "true"
+    '';
+
+  buildPhase = ''
+    DESTDIR=$out make
+    '';
+
+  installPhase = ''
+    make PLUGIN_SCRIPT_DEST=lib/xapi/plugins/ SM_DEST=lib/xapi/sm/ DESTDIR=$out/ install
+    mkdir -p $out/etc/udev/rules.d
+    install -m 0644 xcp-mpath-scsidev-rules $out/etc/udev/rules.d/55-xs-mpath-scsidev.rules
+    mkdir -p $out/etc/udev/scripts
+    install -m 0755 xcp-mpath-scsidev-script $out/etc/udev/scripts/xs-mpath-scsidev.sh
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/sm;
+    description = "XCP storage managers";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xe-create-templates/default.nix b/pkgs/applications/virtualization/xapi/xe-create-templates/default.nix
new file mode 100644
index 000000000000..50cc3b359fd8
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xe-create-templates/default.nix
@@ -0,0 +1,45 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib, lwt, obuild, stdext, xcp-idl, xen-api-client, xen-api-libs-transitional, xmlm, xcp-inventory, uuidm, uri, sexplib, rpc, re, message-switch, cstruct, cohttp, cmdliner, libev}:
+
+stdenv.mkDerivation {
+  name = "xe-create-templates-0.9.3";
+  version = "0.9.3";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xcp-guest-templates/archive/v0.9.3/xe-create-templates-0.9.3.tar.gz";
+    sha256 = "02ka98yn2m1ls4idfl57wjzqm3i5x066av6kbl08j0ki0z27sflg";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib lwt obuild stdext xcp-idl xen-api-client xen-api-libs-transitional xmlm xcp-inventory uuidm uri sexplib rpc re message-switch cstruct cohttp cmdliner libev ];
+
+  configurePhase = ''
+    cat << EOF >> findlib.conf
+    destdir="$OCAMLFIND_DESTDIR"
+    path="$OCAMLPATH"
+    ldconf="ignore"
+    ocamlc="ocamlc.opt"
+    ocamlopt="ocamlopt.opt"
+    ocamldep="ocamldep.opt"
+    ocamldoc="ocamldoc.opt"
+    EOF
+    export OCAMLFIND_CONF=`pwd`/findlib.conf
+
+    obuild configure
+    '';
+
+  buildPhase = ''
+    obuild build
+    '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m 0755 dist/build/xe-create-templates/xe-create-templates $out/bin/
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xcp-guest-templates;
+    description = "Creates default XenServer templates";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xenops-cli/default.nix b/pkgs/applications/virtualization/xapi/xenops-cli/default.nix
new file mode 100644
index 000000000000..345e75e7dc8f
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xenops-cli/default.nix
@@ -0,0 +1,34 @@
+{stdenv, fetchurl, ocaml, cmdliner, findlib, rpc, uuidm, xcp-idl, uri, re, cohttp, message-switch, fd-send-recv, xcp-inventory}:
+
+stdenv.mkDerivation {
+  name = "xenops-cli-0.9.1";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xenops-cli/archive/xenops-cli-0.9.1/xenops-cli-0.9.1.tar.gz";
+    sha256 = "0g8s5q1z05nak10sgsvkh7yxqb19rvdypab07i7nr7bf1aq9kci1";
+  };
+
+  buildInputs = [ ocaml cmdliner findlib rpc uuidm xcp-idl uri re cohttp message-switch fd-send-recv xcp-inventory ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make
+    '';
+
+  #createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    install main.native $out/sbin/xenops-cli
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xenops-cli;
+    description = "CLI for xenopsd, the xapi toolstack domain manager";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xenopsd/default.nix b/pkgs/applications/virtualization/xapi/xenopsd/default.nix
new file mode 100644
index 000000000000..0a87af14fb3d
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xenopsd/default.nix
@@ -0,0 +1,71 @@
+{stdenv, xenserver-buildroot, fetchurl, forkexecd, libvirt, ocaml, xen, cmdliner, cohttp, findlib, libvirt, oclock, qmp, rpc, sexplib, uuidm, uutf, xcp-idl, xcp-inventory, xcp-rrd, xenstore, xenstore-clients, message-switch, lwt}:
+
+stdenv.mkDerivation {
+  name = "xenopsd-0.9.46";
+  version = "0.9.46";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xenopsd/archive/v0.9.46/xenopsd-0.9.46.tar.gz";
+    sha256 = "0ig6kvfcx09iz459a6i5q2rvxs7inzrmy0f9fdsag9x2bskdlyxg";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenopsd-32a56a1a800fe9d1e917a986734baac695776152" ];
+
+  buildInputs = [ forkexecd libvirt ocaml cmdliner cohttp findlib libvirt oclock qmp rpc sexplib uuidm uutf xcp-idl xcp-inventory xcp-rrd xenstore xenstore-clients message-switch lwt xen ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenopsd-xc-init xenopsd-xc-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenopsd-simulator-init xenopsd-simulator-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenopsd-libvirt-init xenopsd-libvirt-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenopsd-xenlight-init xenopsd-xenlight-init
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/make-xsc-xenopsd.conf make-xsc-xenopsd.conf
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenopsd-network-conf xenopsd-network-conf
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenopsd-vncterm-wrapper xenopsd-vncterm-wrapper
+
+    sh configure --libexecdir libexec/xenopsd
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    install -D _build/libvirt/xenops_libvirt_main.native     $out/sbin/xenopsd-libvirt
+    install -D _build/simulator/xenops_simulator_main.native $out/sbin/xenopsd-simulator
+    install -D _build/xc/xenops_xc_main.native               $out/sbin/xenopsd-xc
+    install -D _build/xl/xenops_xl_main.native               $out/sbin/xenopsd-xenlight
+
+    mkdir -p $out/libexec/xenopsd
+    install -D scripts/vif $out/libexec/xenopsd/vif
+    install -D scripts/vif-real $out/libexec/xenopsd/vif-real
+    install -D scripts/block $out/libexec/xenopsd/block
+    install -D scripts/qemu-dm-wrapper $out/libexec/xenopsd/qemu-dm-wrapper
+    install -D xenopsd-vncterm-wrapper $out/libexec/xenopsd/vncterm-wrapper
+    install -D scripts/qemu-vif-script $out/libexec/xenopsd/qemu-vif-script
+    install -D scripts/setup-vif-rules $out/libexec/xenopsd/setup-vif-rules
+    install -D scripts/common.py $out/libexec/xenopsd/common.py
+    install -D scripts/network.conf $out/libexec/xenopsd/network.conf
+
+    mkdir -p $out/etc/init.d
+    install -D -m 0755 xenopsd-xenlight-init $out/etc/init.d/xenopsd-xenlight
+    install -m 0755 xenopsd-libvirt-init $out/etc/init.d/xenopsd-libvirt
+    install -m 0755 xenopsd-xc-init $out/etc/init.d/xenopsd-xc
+    install -m 0755 xenopsd-simulator-init $out/etc/init.d/xenopsd-simulator
+
+
+    mkdir -p $out/etc/xapi
+    chmod 755 make-xsc-xenopsd.conf
+    LIBEXECDIR=libexec/xenopsd ETCDIR=$out/etc/xapi SCRIPTSDIR=libexec/xenopsd DESTDIR=$out ./make-xsc-xenopsd.conf > xenopsd-conf
+    install -m 0644 xenopsd-conf $out/etc/xenopsd.conf
+    install -m 0644 xenopsd-network-conf $out/etc/xapi/network.conf
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xenopsd;
+    description = "Simple VM manager";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xenserver-core/default.nix b/pkgs/applications/virtualization/xapi/xenserver-core/default.nix
new file mode 100644
index 000000000000..4978268215d1
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xenserver-core/default.nix
@@ -0,0 +1,28 @@
+{stdenv, xenserver-buildroot, fetchurl}:
+
+stdenv.mkDerivation {
+  name = "xenserver-core-0.10.0";
+  version = "0.10.0";
+
+  unpackPhase = "true";
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/xenserver-readme xenserver-readme
+    '';
+
+  buildPhase = "true";
+
+
+  installPhase = ''
+    mkdir -p $out/usr/share/doc/xenserver
+    install -m 0644 xenserver-readme $out/usr/share/doc/xenserver/README
+    '';
+
+  meta = {
+    homepage = http://www.xenserver.org/;
+    description = "A virtual package which installs the xapi toolstack";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xenserver-install-wizard/default.nix b/pkgs/applications/virtualization/xapi/xenserver-install-wizard/default.nix
new file mode 100644
index 000000000000..d41b6574903a
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xenserver-install-wizard/default.nix
@@ -0,0 +1,29 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation {
+  name = "xenserver-install-wizard-0.2.39";
+  version = "0.2.39";
+
+  src = fetchurl {
+    url = "https://github.com/xenserver/xenserver-install-wizard/archive/0.2.39/xenserver-install-wizard-0.2.39.tar.gz";
+    sha256 = "1z2ccj80sq2i6f9gacr34pr05pax2sz1wqhvm0dph1qa2cxyciwr";
+  };
+
+  configurePhase = "true";
+
+  buildPhase = "true";
+
+  installPhase = ''
+    make DESTDIR=$out
+    mkdir -p $out/bin
+    ln -s $out/usr/share/xenserver-install-wizard/xenserver-install-wizard.py $out/bin/xenserver-install-wizard
+    '';
+
+  meta = {
+    homepage = https://github.com/xenserver/xenserver-install-wizard;
+    description = "A simple wizard to configure a XenServer";
+    license = stdenv.lib.licenses.lgpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xsconsole/default.nix b/pkgs/applications/virtualization/xapi/xsconsole/default.nix
new file mode 100644
index 000000000000..76e1cfc29af2
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xsconsole/default.nix
@@ -0,0 +1,34 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation {
+  name = "xsconsole-0.9.0";
+  version = "0.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/jamesbulpin/xsconsole/archive/0.9.0/xsconsole-0.9.0.tar.gz";
+    sha256 = "0wx9zb8inbch59mj2hkm58krwr0l6vvlj67xnyp7mxixfra61552";
+  };
+
+  patches = [ ./install.patch ];
+
+  configurePhase = "true";
+
+  buildPhase = "true";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/lib
+    make install-base DESTDIR=$out LIBDIR=$out/lib PREFIX=$out
+    '';
+    # TODO: install python libs properly
+    #mkdir -p $out/lib/${python.libPrefix}/site-packages
+    #make install-base DESTDIR=$out LIBDIR=$out/lib/${python.libPrefix}/site-packages PREFIX=$out
+
+  meta = {
+    homepage = https://github.com/jamesbulpin/xsconsole;
+    description = "XenServer Host Configuration Console";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/applications/virtualization/xapi/xsconsole/install.patch b/pkgs/applications/virtualization/xapi/xsconsole/install.patch
new file mode 100644
index 000000000000..e176f97870ef
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xsconsole/install.patch
@@ -0,0 +1,17 @@
+diff -uNr xsconsole-0.9.0/Makefile xsconsole-0.9.0-new/Makefile
+--- xsconsole-0.9.0/Makefile	2015-01-02 10:19:11.902987253 +0100
++++ xsconsole-0.9.0-new/Makefile	2015-01-02 10:24:28.047212814 +0100
+@@ -2,10 +2,10 @@
+ # Makefile for xsconsole
+ # Copyright (c) Citrix Systems 2007
+ 
+-PREFIX=$(DESTDIR)/usr
+-LIBDIR=$(DESTDIR)/usr/lib64/
++PREFIX?=$(DESTDIR)/usr
++LIBDIR?=$(DESTDIR)/usr/lib
+ 
+-INSTALL=/usr/bin/install
++INSTALL=install
+ 
+ BIN_MODE := 755
+ LIB_MODE := 644
diff --git a/pkgs/applications/virtualization/xapi/xsiostat/default.nix b/pkgs/applications/virtualization/xapi/xsiostat/default.nix
new file mode 100644
index 000000000000..119131f78a62
--- /dev/null
+++ b/pkgs/applications/virtualization/xapi/xsiostat/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation {
+  name = "xsiostat-0.2.0";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/xenserver/xsiostat/archive/0.2.0/xsiostat-0.2.0.tar.gz";
+    sha256 = "1siysvl81z0wgqnnawi1igivw1gjh7ilbfybicr90x2g8yipaq95";
+  };
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make
+    '';
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    install -m 0755 xsiostat $out/sbin/xsiostat
+    '';
+
+  meta = {
+    homepage = https://github.com/xenserver/xsiostat;
+    description = "XenServer IO stat thingy";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0126504a330c..53072976d059 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13221,6 +13221,115 @@ let
   win-pvdrivers = callPackage ../applications/virtualization/driver/win-pvdrivers { };
   win-signed-gplpv-drivers = callPackage ../applications/virtualization/driver/win-signed-gplpv-drivers { };
 
+  forkexecd = callPackage ../applications/virtualization/xapi/forkexecd {
+    inherit (ocamlPackages) fd-send-recv cmdliner findlib re rpc stdext uuidm xcp-idl uri cohttp xcp-inventory;
+  };
+
+  message-switch = callPackage ../applications/virtualization/xapi/message-switch {
+    inherit (ocamlPackages) lwt async camlp4 cmdliner cohttp findlib re rpc;
+  };
+
+  xenserver-core = callPackage ../applications/virtualization/xapi/xenserver-core { };
+
+  xenserver-install-wizard = callPackage ../applications/virtualization/xapi/xenserver-install-wizard { };
+
+  xsconsole = callPackage ../applications/virtualization/xapi/xsconsole { };
+
+  xsiostat = callPackage ../applications/virtualization/xapi/xsiostat { };
+
+  blktap = callPackage ../applications/virtualization/xapi/blktap { xen = xen_xenServer; };
+
+  deriving-ocsigen = callPackage ../applications/virtualization/xapi/deriving-ocsigen {
+    inherit (ocamlPackages) camlp4 findlib;
+  };
+
+  mirage-testvm = callPackage ../applications/virtualization/xapi/mirage-testvm {
+    inherit (ocamlPackages) camlp4 cohttp cstruct evtchn findlib gnt io-page ipaddr lwt mirage-block-xen mirage-clock-xen mirage-console-xen mirage-types mirage-xen rpc shared-memory-ring testvmlib vchan xenstore xenstore-clients;
+  };
+
+  sm-cli = callPackage ../applications/virtualization/xapi/sm-cli {
+    inherit (ocamlPackages) cmdliner findlib obuild re rpc xcp-idl xcp-inventory uri sexplib fd-send-recv cohttp;
+  };
+
+  squeezed = callPackage ../applications/virtualization/xapi/squeezed {
+    inherit (ocamlPackages) cmdliner findlib re rpc stdext uuidm xcp-idl xenstore xenstore-clients uri cohttp xcp-inventory lwt;
+    xen = xen_xenServer;
+  };
+
+  vhd-tool = callPackage ../applications/virtualization/xapi/vhd-tool {
+    inherit (ocamlPackages) cmdliner findlib io-page lwt nbd sha tapctl tar vhd xcp-idl xenstore xenstore-clients uri cohttp re xcp-inventory;
+  };
+
+  vncterm = callPackage ../applications/virtualization/xapi/vncterm { };
+
+  xapi-libvirt-storage = callPackage ../applications/virtualization/xapi/xapi-libvirt-storage {
+    inherit (ocamlPackages) cmdliner cohttp findlib libvirt re rpc xcp-idl fd-send-recv xcp-inventory;
+  };
+
+  xapi-quicktest = callPackage ../applications/virtualization/xapi/xapi-quicktest {
+    inherit (ocamlPackages) camlp4 cmdliner evtchn findlib gnt ipaddr lwt testvmlib vchan xen-api-client xenstore xenstore-clients mirage-types;
+    xen = xen_xenServer;
+  };
+
+  xapi-storage = callPackage ../applications/virtualization/xapi/xapi-storage {
+    inherit (ocamlPackages) cmdliner cow findlib rpc xmlm;
+    inherit (pythonPackages) python setuptools;
+  };
+
+  xcp-python-libs = callPackage ../applications/virtualization/xapi/xcp-python-libs {
+    inherit (pythonPackages) python setuptools;
+  };
+
+  #TODO: builds, but is still broken; python packages from xen_xenServer are not passed in correctly
+  xcp-sm = callPackage ../applications/virtualization/xapi/xcp-sm {
+    inherit (pythonPackages) python mock;
+    xen = xen_xenServer;
+  };
+
+  xe-create-templates = callPackage ../applications/virtualization/xapi/xe-create-templates {
+    inherit (ocamlPackages) camlp4 findlib lwt obuild stdext xcp-idl xen-api-client xen-api-libs-transitional xmlm xcp-inventory uuidm uri sexplib rpc re cstruct cohttp cmdliner;
+  };
+
+  xenops-cli = callPackage ../applications/virtualization/xapi/xenops-cli {
+    inherit (ocamlPackages) cmdliner findlib rpc uuidm xcp-idl uri re cohttp fd-send-recv xcp-inventory;
+  };
+
+  ezlvm = callPackage ../applications/virtualization/xapi/ezlvm {
+    inherit (ocamlPackages) camlp4 cmdliner findlib ounit re uri ocamlscript rpc;
+  };
+
+  ffs = callPackage ../applications/virtualization/xapi/ffs {
+    inherit (ocamlPackages) cmdliner cohttp cstruct findlib re rpc xcp-idl ocamlscript;
+  };
+
+  linux-guest-loader = callPackage ../applications/virtualization/xapi/linux-guest-loader {
+    inherit (pythonPackages) python setuptools;
+  };
+
+  xapi = callPackage ../applications/virtualization/xapi/xapi {
+    inherit (ocamlPackages) camlp4 cdrom cmdliner fd-send-recv findlib nbd netdev oclock opasswd ounit rpc rrdd-plugin ssl stdext tapctl tar xcp-idl xcp-inventory xcp-rrd xen-api-client xen-api-libs-transitional xenstore xenstore-clients utop uri re cohttp;
+    xen = xen_xenServer;
+    omake=omake_rc1;
+  };
+
+  xapi-storage-script = callPackage ../applications/virtualization/xapi/xapi-storage-script {
+    inherit (ocamlPackages) async-inotify camlp4 findlib rpc xcp-idl fd-send-recv xcp-inventory;
+  };
+
+  xcp-networkd = callPackage ../applications/virtualization/xapi/xcp-networkd {
+    inherit (ocamlPackages) findlib netlink ounit rpc stdext xcp-idl xcp-inventory xen-api-client xen-api-libs-transitional uri re cohttp;
+  };
+
+  xcp-rrdd = callPackage ../applications/virtualization/xapi/xcp-rrdd {
+    inherit (ocamlPackages) camlp4 findlib oclock rpc rrd-transport xcp-idl xcp-inventory xcp-rrd xen-api-libs-transitional xenops uri re cohttp xenstore-clients xenstore;
+    xen = xen_xenServer;
+  };
+
+  xenopsd = callPackage ../applications/virtualization/xapi/xenopsd {
+    inherit (ocamlPackages) cmdliner cohttp findlib libvirt oclock qmp rpc sexplib uuidm uutf xcp-idl xcp-inventory xcp-rrd xenstore xenstore-clients lwt;
+    xen = xen_xenServer;
+  };
+
   xfe = callPackage ../applications/misc/xfe {
     fox = fox_1_6;
   };
