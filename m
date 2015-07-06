From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-modules needed for XAPI
Date: Mon, 06 Jul 2015 23:06:34 +0000
Message-ID: <8672.patch.d997c25f4991@nixpkgs.nixlore.dev>
In-Reply-To: <8672@nixpkgs.nixlore.dev>
References: <8672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8672/commits/d997c25f499164a2c5a66a2a40a23184af4feefb
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/async-inotify/default.nix   | 39 ++++++++
 .../ocaml-modules/backtrace/default.nix       | 29 ++++++
 .../ocaml-modules/cdrom/default.nix           | 32 +++++++
 .../development/ocaml-modules/cow/default.nix | 33 +++++++
 .../development/ocaml-modules/crc/default.nix | 35 +++++++
 .../ocaml-modules/ctypes/meta.patch           | 13 +++
 .../ocaml-modules/dyntype/default.nix         | 30 ++++++
 .../ocaml-modules/evtchn/default.nix          | 31 +++++++
 .../ocaml-modules/fd-send-recv/default.nix    | 36 ++++++++
 .../development/ocaml-modules/gnt/default.nix | 33 +++++++
 .../ocaml-modules/inotify/default.nix         | 40 ++++++++
 .../ocaml-modules/libvirt/default.nix         | 52 +++++++++++
 .../mirage-block-xen/default.nix              | 33 +++++++
 .../mirage-clock-unix/default.nix             | 32 +++++++
 .../mirage-clock-xen/default.nix              | 32 +++++++
 .../mirage-console-xen/default.nix            | 32 +++++++
 .../ocaml-modules/mirage-types/default.nix    | 32 +++++++
 .../ocaml-modules/mirage-xen/default.nix      | 36 ++++++++
 .../ocaml-modules/mirage/default.nix          | 33 +++++++
 .../development/ocaml-modules/nbd/default.nix | 42 +++++++++
 .../ocaml-modules/netdev/default.nix          | 35 +++++++
 .../ocaml-modules/netlink/default.nix         | 47 ++++++++++
 .../ocaml-modules/netlink/notest.patch        | 12 +++
 .../ocaml-modules/obuild/default.nix          | 31 +++++++
 .../ocaml-modules/oclock/default.nix          | 35 +++++++
 .../development/ocaml-modules/omd/default.nix | 39 ++++++++
 .../ocaml-modules/opasswd/default.nix         | 40 ++++++++
 .../ocaml-modules/pa-pipebang/default.nix     | 37 ++++++++
 .../development/ocaml-modules/qmp/default.nix | 43 +++++++++
 .../development/ocaml-modules/rpc/default.nix | 33 +++++++
 .../ocaml-modules/rrd-transport/default.nix   | 37 ++++++++
 .../ocaml-modules/rrdd-plugin/default.nix     | 34 +++++++
 .../development/ocaml-modules/sha/default.nix | 31 +++++++
 .../shared-memory-ring/default.nix            | 31 +++++++
 .../ocaml-modules/stdext/default.nix          | 31 +++++++
 .../ocaml-modules/tapctl/default.nix          | 36 ++++++++
 .../development/ocaml-modules/tar/default.nix | 35 +++++++
 .../ocaml-modules/testvmlib/default.nix       | 37 ++++++++
 .../ocaml-modules/vchan/default.nix           | 33 +++++++
 .../development/ocaml-modules/vhd/default.nix | 39 ++++++++
 .../ocaml-modules/xcp-idl/default.nix         | 34 +++++++
 .../ocaml-modules/xcp-inventory/default.nix   | 39 ++++++++
 .../ocaml-modules/xcp-rrd/default.nix         | 43 +++++++++
 .../ocaml-modules/xen-api-client/default.nix  | 35 +++++++
 .../xen-api-libs-transitional/default.nix     | 34 +++++++
 .../ocaml-modules/xenops/default.nix          | 33 +++++++
 .../xenstore-clients/default.nix              | 30 ++++++
 .../ocaml-modules/xenstore/default.nix        | 36 ++++++++
 pkgs/top-level/all-packages.nix               | 92 +++++++++++++++++++
 49 files changed, 1747 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/async-inotify/default.nix
 create mode 100644 pkgs/development/ocaml-modules/backtrace/default.nix
 create mode 100644 pkgs/development/ocaml-modules/cdrom/default.nix
 create mode 100644 pkgs/development/ocaml-modules/cow/default.nix
 create mode 100644 pkgs/development/ocaml-modules/crc/default.nix
 create mode 100644 pkgs/development/ocaml-modules/ctypes/meta.patch
 create mode 100644 pkgs/development/ocaml-modules/dyntype/default.nix
 create mode 100644 pkgs/development/ocaml-modules/evtchn/default.nix
 create mode 100644 pkgs/development/ocaml-modules/fd-send-recv/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gnt/default.nix
 create mode 100644 pkgs/development/ocaml-modules/inotify/default.nix
 create mode 100644 pkgs/development/ocaml-modules/libvirt/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-block-xen/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-clock-unix/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-clock-xen/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-console-xen/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-types/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-xen/default.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage/default.nix
 create mode 100644 pkgs/development/ocaml-modules/nbd/default.nix
 create mode 100644 pkgs/development/ocaml-modules/netdev/default.nix
 create mode 100644 pkgs/development/ocaml-modules/netlink/default.nix
 create mode 100644 pkgs/development/ocaml-modules/netlink/notest.patch
 create mode 100644 pkgs/development/ocaml-modules/obuild/default.nix
 create mode 100644 pkgs/development/ocaml-modules/oclock/default.nix
 create mode 100644 pkgs/development/ocaml-modules/omd/default.nix
 create mode 100644 pkgs/development/ocaml-modules/opasswd/default.nix
 create mode 100644 pkgs/development/ocaml-modules/pa-pipebang/default.nix
 create mode 100644 pkgs/development/ocaml-modules/qmp/default.nix
 create mode 100644 pkgs/development/ocaml-modules/rpc/default.nix
 create mode 100644 pkgs/development/ocaml-modules/rrd-transport/default.nix
 create mode 100644 pkgs/development/ocaml-modules/rrdd-plugin/default.nix
 create mode 100644 pkgs/development/ocaml-modules/sha/default.nix
 create mode 100644 pkgs/development/ocaml-modules/shared-memory-ring/default.nix
 create mode 100644 pkgs/development/ocaml-modules/stdext/default.nix
 create mode 100644 pkgs/development/ocaml-modules/tapctl/default.nix
 create mode 100644 pkgs/development/ocaml-modules/tar/default.nix
 create mode 100644 pkgs/development/ocaml-modules/testvmlib/default.nix
 create mode 100644 pkgs/development/ocaml-modules/vchan/default.nix
 create mode 100644 pkgs/development/ocaml-modules/vhd/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xcp-idl/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xcp-inventory/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xcp-rrd/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xen-api-client/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xen-api-libs-transitional/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xenops/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xenstore-clients/default.nix
 create mode 100644 pkgs/development/ocaml-modules/xenstore/default.nix

diff --git a/pkgs/development/ocaml-modules/async-inotify/default.nix b/pkgs/development/ocaml-modules/async-inotify/default.nix
new file mode 100644
index 000000000000..47aa6d330c09
--- /dev/null
+++ b/pkgs/development/ocaml-modules/async-inotify/default.nix
@@ -0,0 +1,39 @@
+{stdenv, fetchurl, ocaml, async, async-find, camlp4, comparelib, custom-printf, enumerate, findlib, herelib, inotify, sexplib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-async-inotify-111.28.00";
+  version = "111.28.00";
+
+  src = fetchurl {
+    url = "https://ocaml.janestreet.com/core/111.28.00/individual/async_inotify-111.28.00.tar.gz";
+    sha256 = "11q6zy5v0lqmz4cprjfm8azxjw4nqxi26jx1aajgazp8dd7ay28v";
+  };
+
+  buildInputs = [ ocaml camlp4 comparelib custom-printf enumerate findlib herelib sexplib ];
+
+  propagatedBuildInputs = [ async-find async inotify ];
+
+  configurePhase = ''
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
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/janestreet/async_inotify;
+    description = "Jane Street Capital's asynchronous execution library (core)";
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/backtrace/default.nix b/pkgs/development/ocaml-modules/backtrace/default.nix
new file mode 100644
index 000000000000..d84f1fe98870
--- /dev/null
+++ b/pkgs/development/ocaml-modules/backtrace/default.nix
@@ -0,0 +1,29 @@
+{stdenv, fetchurl, ocaml, findlib, sexplib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-backtrace-0.1";
+  version = "0.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/backtrace/archive/v0.1/ocaml-backtrace-0.1.tar.gz";
+    sha256 = "0ihcjinxz9imcfpk6xmczwlhp35lav8bcz2c1li4m4n2c0kxrbr0";
+  };
+
+  buildInputs = [ ocaml findlib ];
+  propagatedBuildInputs = [ sexplib ];
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $out/lib/ocaml
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/backtrace;
+    description = "Library for processing backtraces across hosts/processes/languages";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cdrom/default.nix b/pkgs/development/ocaml-modules/cdrom/default.nix
new file mode 100644
index 000000000000..b5df8674cdb9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cdrom/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, ocaml, findlib, obuild}:
+
+stdenv.mkDerivation {
+  name = "ocaml-cdrom-0.9.1";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/cdrom/archive/cdrom-0.9.1/cdrom-0.9.1.tar.gz";
+    sha256 = "1q0f58xi9v91mqzrgz0g0w1k235s6qjak30cj12688ify3l0wh5x";
+  };
+
+  buildInputs = [ ocaml findlib obuild ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    export OCAMLFIND_LDCONF=ignore
+    make install DESTDIR=$OCAMLFIND_DESTDIR
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/cdrom;
+    description = "Query the state of CDROM devices";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cow/default.nix b/pkgs/development/ocaml-modules/cow/default.nix
new file mode 100644
index 000000000000..57c75aa1352d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cow/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, which, ocaml, dyntype, ezjsonm, findlib, omd, ounit, re, type_conv, ulex, uri, xmlm}:
+
+stdenv.mkDerivation {
+  name = "ocaml-cow-1.0.0";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/ocaml-cow/archive/v1.0.0/ocaml-cow-1.0.0.tar.gz";
+    sha256 = "0svcbn209i76mc4cpm7s881l3kl2z3jkak453vwdy50pvsg51y03";
+  };
+
+  buildInputs = [ which ocaml findlib ounit type_conv xmlm ];
+
+  propagatedBuildInputs = [ dyntype ezjsonm omd re ulex uri ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export DESTDIR=$OCAMLFIND_DESTDIR
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/ocaml-cow;
+    description = "XML, JSON, HTML, CSS, and Markdown syntax and libraries";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/crc/default.nix b/pkgs/development/ocaml-modules/crc/default.nix
new file mode 100644
index 000000000000..ba0437c5a37c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/crc/default.nix
@@ -0,0 +1,35 @@
+{stdenv, fetchurl, ocaml, cstruct, findlib, ounit}:
+
+stdenv.mkDerivation {
+  name = "ocaml-crc-0.9.1";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-crc/archive/0.9.1/ocaml-crc-0.9.1.tar.gz";
+    sha256 = "1azw2dqb7rx2p9x8qnxw4vpi1k3j78bpj8k62cblifn0gzpd2yii";
+  };
+
+  buildInputs = [ ocaml cstruct findlib ounit ];
+
+  configurePhase = ''
+    ocaml setup.ml -configure --prefix $out --destdir $out
+    '';
+
+  buildPhase = ''
+    ocaml setup.ml -build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ocaml-crc/;
+    description = "CRC implementation for OCaml";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/ctypes/meta.patch b/pkgs/development/ocaml-modules/ctypes/meta.patch
new file mode 100644
index 000000000000..0580f2a62f90
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ctypes/meta.patch
@@ -0,0 +1,13 @@
+diff -uNr ocaml-ctypes-ocaml-ctypes-0.2.2/META ocaml-ctypes-ocaml-ctypes-0.2.2-new/META
+--- ocaml-ctypes-ocaml-ctypes-0.2.2/META	2013-11-20 13:49:04.000000000 +0100
++++ ocaml-ctypes-ocaml-ctypes-0.2.2-new/META	2014-12-31 11:12:15.787412242 +0100
+@@ -6,6 +6,9 @@
+ archive(native) = "ctypes.cmxa"
+ archive(native, plugin) = "ctypes.cmxs"
+ exists_if = "ctypes.cma"
++linkopts = "-cclib -lffi -ccopt -L@LIBFFI@"
++linkopts(plugin) = "-dllib -lffi -dllpath @LIBFFI@"
++
+ 
+ package "top" (
+   version = "0.2.2"
diff --git a/pkgs/development/ocaml-modules/dyntype/default.nix b/pkgs/development/ocaml-modules/dyntype/default.nix
new file mode 100644
index 000000000000..3ed115cdab53
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dyntype/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib, type_conv}:
+
+stdenv.mkDerivation {
+  name = "ocaml-dyntype-0.9.0";
+  version = "0.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/dyntype/archive/dyntype-0.9.0.tar.gz";
+    sha256 = "1l5i5924wf3bdw4z9mbg9f8v29nymymf9kg9lk723l8kfrzl3sb0";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib type_conv ];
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
+    homepage = https://github.com/mirage/dyntype/;
+    description = "syntax extension which makes OCaml types and values easier to manipulate programmatically";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/evtchn/default.nix b/pkgs/development/ocaml-modules/evtchn/default.nix
new file mode 100644
index 000000000000..1b8fe8ddd7a0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/evtchn/default.nix
@@ -0,0 +1,31 @@
+{stdenv, fetchurl, ocaml, xen, camlp4, cmdliner, cstruct, findlib, io-page, lwt, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-evtchn-1.0.5";
+  version = "1.0.5";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/ocaml-evtchn/archive/v1.0.5/ocaml-evtchn-1.0.5.tar.gz";
+    sha256 = "0n7hz0mmg4ibchvpp0hzicky0gy1515hrhpsl9csybfmqxmmbqfa";
+  };
+
+  buildInputs = [ ocaml xen camlp4 cmdliner cstruct findlib io-page lwt libev ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/ocaml-evtchn/;
+    description = "OCaml bindings for userspace Xen event channel controls";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/fd-send-recv/default.nix b/pkgs/development/ocaml-modules/fd-send-recv/default.nix
new file mode 100644
index 000000000000..c75f80cf0d55
--- /dev/null
+++ b/pkgs/development/ocaml-modules/fd-send-recv/default.nix
@@ -0,0 +1,36 @@
+{stdenv, fetchurl, ocaml, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-fd-send-recv-1.0.1";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-fd-send-recv/archive/ocaml-fd-send-recv-1.0.1/ocaml-fd-send-recv-1.0.1.tar.gz";
+    sha256 = "14iw9zlz1bd2qvn4wzp54bhhz3gy704h2mwhd39r6921cfdi0kv6";
+  };
+
+  buildInputs = [ ocaml findlib ];
+
+  configurePhase = ''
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
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    export OCAMLFIND_LDCONF=ignore
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ocaml-fd-send-recv;
+    description = "Bindings to sendmsg/recvmsg for fd passing under Linux";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/gnt/default.nix b/pkgs/development/ocaml-modules/gnt/default.nix
new file mode 100644
index 000000000000..7a2f338ea8c8
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gnt/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, ocaml, xen, camlp4, cmdliner, cstruct, findlib, io-page, lwt, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-gnt-1.0.0";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-gnt/archive/v1.0.0/ocaml-gnt-1.0.0.tar.gz";
+    sha256 = "1w8b7yv3l70sy7lzmkb1pj7hmh3km5lxsafvadbi00rg2saplsrp";
+  };
+
+  buildInputs = [ ocaml xen camlp4 cmdliner cstruct findlib libev ];
+
+  propagatedBuildInputs = [ lwt io-page ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ocaml-gnt/;
+    description = "OCaml bindings for userspace Xen grant table controls";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/inotify/default.nix b/pkgs/development/ocaml-modules/inotify/default.nix
new file mode 100644
index 000000000000..5d4bbd508191
--- /dev/null
+++ b/pkgs/development/ocaml-modules/inotify/default.nix
@@ -0,0 +1,40 @@
+{stdenv, fetchurl, chrpath, ocaml, camlp4, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-inotify-2.0";
+  version = "2.0";
+
+  src = fetchurl {
+    url = "https://github.com/whitequark/ocaml-inotify/archive/2.0.tar.gz";
+    sha256 = "1lgs2yvsi4sb69h8bbqpfc67gh84dgs6hbdwk7rmhxwmw5mxa1ni";
+  };
+
+  buildInputs = [ chrpath ocaml camlp4 findlib ];
+
+  configurePhase = ''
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
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    ocaml setup.ml -install
+
+    strip $OCAMLFIND_DESTDIR/stublibs/dll*.so
+    chrpath --delete $OCAMLFIND_DESTDIR/stublibs/dll*.so
+    '';
+
+  meta = {
+    homepage = https://github.com/whitequark/ocaml-inotify;
+    description = "Inotify bindings for OCaml.";
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/libvirt/default.nix b/pkgs/development/ocaml-modules/libvirt/default.nix
new file mode 100644
index 000000000000..d414f4e7ae69
--- /dev/null
+++ b/pkgs/development/ocaml-modules/libvirt/default.nix
@@ -0,0 +1,52 @@
+{stdenv, xenserver-buildroot, fetchurl, gawk, libvirt, ocaml, perl, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-libvirt-0.6.1.2";
+  version = "0.6.1.2";
+
+  src = fetchurl {
+    url = "http://libvirt.org/sources/ocaml/ocaml-libvirt-0.6.1.2.tar.gz";
+    sha256 = "10jwi9b917p0j05x55s7qi00pzddyfcdpbhlz81bzwsl5hksbkik";
+  };
+
+  patches = [
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-1-252568550f9bf28b07f4e6d116485205e58afe4a"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-2-c6c9c3fff5993056e0af7219f4fe67ab8db3cdf2"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-3-34a472800ba1908e910318cc5d5ed9588174c1cf"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-4-9d178cbfeb709d2d2fbddb9fcab88e9204c8f995"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-5-2360cd228542c6a523f10daacbd631a753d17208"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-6-7568d6f77d72a77c527cc282511f7a3f37dc7040"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-7-71f683ad53e11c1f0cbc5c250d29647ad5ea0bf3"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-8-d7e0e6112db9411b0d7aaa8cbf5ce85c27e7d52d"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-9-0ec198e7784de1a49672183c961a2498b6c85b90"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-10-0d103e429ddc7942e537a047c8a46ca7ddc58e46"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-11-658970236caa31bbef44562c521d55b9a4689f4d"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-12-31ce6b280a2d987abc484b8f8d1e6cb25a70d737"
+      "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-libvirt-13-fixbuild"
+    ];
+
+  buildInputs = [ gawk libvirt ocaml perl findlib ];
+
+  configurePhase = ''
+    CFLAGS="$RPM_OPT_FLAGS" ./configure --libdir=$out/lib --prefix=$out
+    '';
+
+  buildPhase = ''
+    make all opt depend doc
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export DESTDIR=$out
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    make install-opt
+    '';
+
+  meta = {
+    homepage = http://libvirt.org/ocaml/;
+    description = "OCaml binding for libvirt";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage-block-xen/default.nix b/pkgs/development/ocaml-modules/mirage-block-xen/default.nix
new file mode 100644
index 000000000000..1c393bdaf6d4
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-block-xen/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, ocaml, camlp4, cmdliner, cstruct, evtchn, findlib, gnt, io-page, ipaddr, lwt, mirage-types, mirage-xen, shared-memory-ring}:
+
+stdenv.mkDerivation {
+  name = "ocaml-mirage-block-xen-1.1.0";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-block-xen/archive/v1.1.0/ocaml-mirage-block-xen-1.1.0.tar.gz";
+    sha256 = "00bw6dgzz0x75zxxrp17i28i2ykcg706zp7l82vfv5v899qmvarb";
+  };
+
+  buildInputs = [ ocaml camlp4 cmdliner cstruct evtchn findlib gnt io-page ipaddr lwt mirage-types mirage-xen shared-memory-ring ];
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
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/mirage-block-xen/;
+    description = "Mirage block driver for Xen that implements the blkfront/back protocol";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage-clock-unix/default.nix b/pkgs/development/ocaml-modules/mirage-clock-unix/default.nix
new file mode 100644
index 000000000000..cd517d1e9155
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-clock-unix/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib, mirage-types}:
+
+stdenv.mkDerivation {
+  name = "ocaml-mirage-clock-unix-1.0.0";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-clock/archive/v1.0.0/ocaml-mirage-clock-unix-1.0.0.tar.gz";
+    sha256 = "1lvgp9wvamrd3h5ql4rj61ypjq9xjmmnanqd6v5gv2l9398skhid";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib mirage-types ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make unix-build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make unix-install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/mirage-clock/;
+    description = "A Mirage-compatible Clock library for Unix";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage-clock-xen/default.nix b/pkgs/development/ocaml-modules/mirage-clock-xen/default.nix
new file mode 100644
index 000000000000..d76ecdee8409
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-clock-xen/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib, mirage-types}:
+
+stdenv.mkDerivation {
+  name = "ocaml-mirage-clock-xen-1.0.0";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-clock/archive/v1.0.0/ocaml-mirage-clock-xen-1.0.0.tar.gz";
+    sha256 = "1lvgp9wvamrd3h5ql4rj61ypjq9xjmmnanqd6v5gv2l9398skhid";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib mirage-types ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make xen-build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make xen-install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/mirage-clock/;
+    description = "A Mirage-compatible Clock library for Xen";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage-console-xen/default.nix b/pkgs/development/ocaml-modules/mirage-console-xen/default.nix
new file mode 100644
index 000000000000..22cbf21be79b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-console-xen/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, ocaml, camlp4, evtchn, findlib, gnt, mirage-types, mirage-xen, io-page, lwt}:
+
+stdenv.mkDerivation {
+  name = "ocaml-mirage-console-xen-1.0.2";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-console/archive/v1.0.2/ocaml-mirage-console-xen-1.0.2.tar.gz";
+    sha256 = "14bawi5hqfrjjl3djx712z5qpgm088mbfw2wdh230avh7p8i293a";
+  };
+
+  buildInputs = [ ocaml camlp4 evtchn findlib gnt mirage-types mirage-xen io-page lwt ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make xen-build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make xen-install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/mirage-console/;
+    description = "A Mirage-compatible Console library for Xen";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage-types/default.nix b/pkgs/development/ocaml-modules/mirage-types/default.nix
new file mode 100644
index 000000000000..5ad45c7a0c7d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-types/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, opam, ocaml, cstruct, cmdliner, findlib, io-page, ipaddr, lwt, ounit}:
+
+stdenv.mkDerivation {
+  name = "ocaml-mirage-types-1.2.0";
+  version = "1.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage/archive/v1.2.0/mirage-1.2.0.tar.gz";
+    sha256 = "1mfi74bxwgmdnjb4ka4xd4y5d1z29p6f9q8hs2j15vk70cyb0jxl";
+  };
+
+  buildInputs = [ opam ocaml cstruct cmdliner findlib io-page ipaddr lwt ounit ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make build-types
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install-types
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/mirage;
+    description = "MirageOS interfaces";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage-xen/default.nix b/pkgs/development/ocaml-modules/mirage-xen/default.nix
new file mode 100644
index 000000000000..f79d152f1a29
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-xen/default.nix
@@ -0,0 +1,36 @@
+{stdenv, xenserver-buildroot, fetchurl, which, ocaml, camlp4, cstruct, evtchn, findlib, gnt, io-page, lwt, mirage-clock-xen, mirage-types, shared-memory-ring, xenstore}:
+
+stdenv.mkDerivation {
+  name = "ocaml-mirage-xen-1.1.1";
+  version = "1.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-platform/archive/v1.1.1/ocaml-mirage-xen-1.1.1.tar.gz";
+    sha256 = "09pq1akrpa1q6iznndfjwz6wrmvh9vz3p1wgdqqn6hspkhfmxc5i";
+  };
+
+  buildInputs = [ which ocaml camlp4 cstruct evtchn findlib gnt io-page lwt mirage-types ];
+
+  propagatedBuildInputs = [ mirage-clock-xen shared-memory-ring xenstore ];
+
+  configurePhase = ''
+    cp ${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-mirage-xen.install.sh ocaml-mirage-xen.install.sh
+    '';
+
+  buildPhase = ''
+    make xen-build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    sh ./ocaml-mirage-xen.install.sh $OCAMLFIND_DESTDIR $out
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/mirage-platform/;
+    description = "Mirage OS library for Xen compilation";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage/default.nix b/pkgs/development/ocaml-modules/mirage/default.nix
new file mode 100644
index 000000000000..cc3bc53b7078
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, ocaml, cmdliner, cstruct, findlib, io-page, ipaddr, lwt, mirage-types, ounit}:
+
+stdenv.mkDerivation {
+  name = "ocaml-mirage-1.2.0";
+  version = "1.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage/archive/v1.2.0/mirage-1.2.0.tar.gz";
+    sha256 = "1mfi74bxwgmdnjb4ka4xd4y5d1z29p6f9q8hs2j15vk70cyb0jxl";
+  };
+
+  buildInputs = [ ocaml cmdliner cstruct findlib io-page ipaddr lwt mirage-types ounit ];
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    make PREFIX=$out
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/mirage;
+    description = "MirageOS interfaces";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/nbd/default.nix b/pkgs/development/ocaml-modules/nbd/default.nix
new file mode 100644
index 000000000000..1a421455ae32
--- /dev/null
+++ b/pkgs/development/ocaml-modules/nbd/default.nix
@@ -0,0 +1,42 @@
+{stdenv, fetchurl, makeWrapper, ocaml, camlp4, cmdliner, cstruct, findlib, lwt}:
+
+let
+  ocamlVersion = (builtins.parseDrvName (ocaml.name)).version;
+in
+
+stdenv.mkDerivation {
+  name = "ocaml-nbd-1.0.2";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/nbd/archive/v1.0.2/nbd-1.0.2.tar.gz";
+    sha256 = "0l2w3lkyfm708hr0ns7qvwq3f54xp7s647zg6yznpx6smgs9ivs8";
+  };
+
+  buildInputs = [ makeWrapper ocaml camlp4 cmdliner cstruct findlib lwt ];
+
+  configurePhase = ''
+    export CAML_LD_LIBRARY_PATH=`ocamlfind query cstruct`/../stublibs
+    ./configure --prefix $out
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install
+    wrapProgram $out/bin/nbd-tool \
+        --prefix CAML_LD_LIBRARY_PATH ":" "${ocaml_cstruct}/lib/ocaml/${ocamlVersion}/site-lib/stublibs" \
+        --prefix CAML_LD_LIBRARY_PATH ":" "${ocaml_lwt}/lib/ocaml/${ocamlVersion}/site-lib/lwt"
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/nbd;
+    description = "Pure OCaml implementation of the Network Block Device protocol";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/netdev/default.nix b/pkgs/development/ocaml-modules/netdev/default.nix
new file mode 100644
index 000000000000..86a1dbbe38e5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/netdev/default.nix
@@ -0,0 +1,35 @@
+{stdenv, fetchurl, forkexecd, ocaml, findlib, stdext, uri, re, cohttp, message-switch, xcp-inventory}:
+
+stdenv.mkDerivation {
+  name = "ocaml-netdev-0.9.1";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/netdev/archive/v0.9.1/netdev-0.9.1.tar.gz";
+    sha256 = "06jqww2zmrphgrv8cp195b7b8p5r79mazzsb7wx69vhsjxs8d394";
+  };
+
+  buildInputs = [ forkexecd ocaml findlib stdext uri re cohttp message-switch xcp-inventory ];
+
+  configurePhase = ''
+    ./configure
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/netdev;
+    description = "Manipulate Linux bridges, network devices and openvswitch instances in OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/netlink/default.nix b/pkgs/development/ocaml-modules/netlink/default.nix
new file mode 100644
index 000000000000..3b0b57224e3b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/netlink/default.nix
@@ -0,0 +1,47 @@
+{stdenv, fetchurl, libffi, libnl, ocaml, ctypes, findlib, obuild, camlp4}:
+
+stdenv.mkDerivation {
+  name = "ocaml-netlink-0.2.0";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-netlink/archive/v0.2.0.tar.gz";
+    sha256 = "092b3dhd27hs4gfpfpq8f9r487ri2d8p5gmrzprszc191gzs0a47";
+  };
+
+  patches = [ ./notest.patch ];
+
+  buildInputs = [ libffi libnl ocaml findlib obuild camlp4 ];
+
+  propagatedBuildInputs = [ ctypes ];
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
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    export OCAMLFIND_LDCONF=ignore
+    make install DESTDIR=$OCAMLFIND_DESTDIR
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ocaml-netlink;
+    description = "OCaml bindings to libnl";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/netlink/notest.patch b/pkgs/development/ocaml-modules/netlink/notest.patch
new file mode 100644
index 000000000000..fdb7d130f847
--- /dev/null
+++ b/pkgs/development/ocaml-modules/netlink/notest.patch
@@ -0,0 +1,12 @@
+diff -uNr ocaml-netlink-0.2.0/libnl.obuild ocaml-netlink-0.2.0-new/libnl.obuild
+--- ocaml-netlink-0.2.0/libnl.obuild	2014-12-29 12:19:18.179903866 +0100
++++ ocaml-netlink-0.2.0-new/libnl.obuild	2014-12-29 12:20:14.795478214 +0100
+@@ -8,8 +8,3 @@
+   modules: netlink
+   build-deps: ctypes.foreign
+ 
+-executable test
+-  main: test.ml
+-  src-dir: test
+-  build-deps: netlink
+-
diff --git a/pkgs/development/ocaml-modules/obuild/default.nix b/pkgs/development/ocaml-modules/obuild/default.nix
new file mode 100644
index 000000000000..358460832353
--- /dev/null
+++ b/pkgs/development/ocaml-modules/obuild/default.nix
@@ -0,0 +1,31 @@
+{stdenv, fetchurl, ocaml}:
+
+stdenv.mkDerivation {
+  name = "ocaml-obuild-0.1.1";
+  version = "0.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/ocaml-obuild/obuild/archive/obuild-v0.1.1.tar.gz";
+    sha256 = "19wbvkpfy2r0cl71c3i45z667n6i2jjyjxy8l5j6b4riqdvf39pw";
+  };
+
+  buildInputs = [ ocaml ];
+
+  buildPhase = ''
+    sh bootstrap
+    '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install dist/build/obuild/obuild $out/bin
+    install dist/build/obuild-simple/obuild-simple $out/bin
+    install dist/build/obuild-from-oasis/obuild-from-oasis $out/bin
+    '';
+
+  meta = {
+    homepage = https://github.com/vincenthz/obuild;
+    description = "Simple build tool for OCaml programs";
+    license = stdenv.lib.licenses.bsd2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/oclock/default.nix b/pkgs/development/ocaml-modules/oclock/default.nix
new file mode 100644
index 000000000000..3ccfa42d7dbd
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oclock/default.nix
@@ -0,0 +1,35 @@
+{stdenv, xenserver-buildroot, fetchurl, which, ocaml, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-oclock-0.3";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://github.com/polazarus/oclock/archive/v0.3/oclock-0.3.tar.gz";
+    sha256 = "1swlwwi6vs60x350h6i4dzn7z792cv2dn1gsal8x3fvnwzm7svg4";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/oclock-1-cc-headers" "${xenserver-buildroot}/usr/share/buildroot/SOURCES/oclock-2-destdir" ];
+
+  buildInputs = [ ocaml findlib which ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_DISTDIR=$OCAMLFIND_DESTDIR
+    mkdir -p $OCAMLFIND_DISTDIR/stublibs
+    export OCAMLFIND_LDCONF=ignore
+    make install DESTDIR=$OCAMLFIND_DESTDIR
+    '';
+
+  meta = {
+    homepage = https://github.com/polazarus/oclock;
+    description = "POSIX monotonic clock for OCaml";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
new file mode 100644
index 000000000000..1916ca77b512
--- /dev/null
+++ b/pkgs/development/ocaml-modules/omd/default.nix
@@ -0,0 +1,39 @@
+{stdenv, xenserver-buildroot, fetchurl, ocaml, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-omd-1.0.2";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "https://github.com/ocaml/omd/archive/1.0.2/ocaml-omd-1.0.2.tar.gz";
+    sha256 = "0mc1ni2rm4ypxhxh237xyj6zn0n8lws9bjyswzwill5vr6xq6d62";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-omd-setup.ml.patch" ];
+
+  buildInputs = [ ocaml findlib ];
+
+  configurePhase = ''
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
+    make install
+    cp -r $out/$out/bin $out/bin
+    rm -r $out/nix
+    '';
+
+  meta = {
+    homepage = https://github.com/ocaml/omd;
+    description = "A Markdown frontend in pure OCaml.";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/opasswd/default.nix b/pkgs/development/ocaml-modules/opasswd/default.nix
new file mode 100644
index 000000000000..a1f2e28acf86
--- /dev/null
+++ b/pkgs/development/ocaml-modules/opasswd/default.nix
@@ -0,0 +1,40 @@
+{stdenv, xenserver-buildroot, fetchurl, libffi, ocaml, ctypes, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-opasswd-0.9.3";
+  version = "0.9.3";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-opasswd/archive/0.9.3/ocaml-opasswd-0.9.3.tar.gz";
+    sha256 = "1g1dz52qr1bcgcpyd4lhyd1lsxripm4bkhi5mbjvlsyc7l696lqm";
+  };
+
+  patches = [ "${xenserver-buildroot}/usr/share/buildroot/SOURCES/ocaml-opasswd-ocaml-4.00.1.patch" ];
+
+  buildInputs = [ libffi ocaml findlib ];
+
+  propagatedBuildInputs = [ ctypes ];
+
+  configurePhase = ''
+    ocaml setup.ml -configure --destdir $out --prefix $out
+  '';
+
+  buildPhase = ''
+    ocaml setup.ml -build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export DESTDIR=$OCAMLFIND_DESTDIR
+    ocaml setup.ml -install
+    rm -f $out/usr/local/bin/opasswd_test
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ocaml-opasswd;
+    description = "OCaml interface to the glibc passwd/shadow password functions";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/pa-pipebang/default.nix b/pkgs/development/ocaml-modules/pa-pipebang/default.nix
new file mode 100644
index 000000000000..5030c1c3e1bc
--- /dev/null
+++ b/pkgs/development/ocaml-modules/pa-pipebang/default.nix
@@ -0,0 +1,37 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-pa-pipebang-110.01.00";
+  version = "110.01.00";
+
+  src = fetchurl {
+    url = "https://ocaml.janestreet.com/ocaml-core/110.01.00/individual/pipebang-110.01.00.tar.gz";
+    sha256 = "15lh68w1vvvng9yk82n89xrdx4cd1h3bx5jifw5dyp610yb8v1d8";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib  ];
+
+  configurePhase = ''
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
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/janestreet/pipebang;
+    description = "Syntax extension to transform x |! f into f x";
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/qmp/default.nix b/pkgs/development/ocaml-modules/qmp/default.nix
new file mode 100644
index 000000000000..c9699287627f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/qmp/default.nix
@@ -0,0 +1,43 @@
+{stdenv, fetchurl, ocaml, cmdliner, findlib, obuild, ounit, yojson}:
+
+stdenv.mkDerivation {
+  name = "ocaml-qmp-0.9.2";
+  version = "0.9.2";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-qmp/archive/0.9.2/ocaml-qmp-0.9.2.tar.gz";
+    sha256 = "1ip107z7jn62csjrax13naz86lgd5jrnpic80rq2yrwd80yr07i8";
+  };
+
+  buildInputs = [ ocaml cmdliner findlib obuild ounit ];
+  propagatedBuildInputs = [ yojson ];
+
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
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install DESTDIR=$OCAMLFIND_DESTDIR
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ocaml-qmp;
+    description = "Pure OCaml implementation of the Qemu Message Protocol (QMP)";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/rpc/default.nix b/pkgs/development/ocaml-modules/rpc/default.nix
new file mode 100644
index 000000000000..158c818bb4ad
--- /dev/null
+++ b/pkgs/development/ocaml-modules/rpc/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib, lwt, type_conv, xmlm, js_of_ocaml}:
+
+stdenv.mkDerivation {
+  name = "ocaml-rpc-1.5.1";
+  version = "1.5.1";
+
+  src = fetchurl {
+    url = "https://github.com/samoht/ocaml-rpc/archive/1.5.1/ocaml-rpc-1.5.1.tar.gz";
+    sha256 = "1q7mkrrzi1kzidlzqk8wdcx1zhf4l25fl91ajh04mdpzmlw05j25";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib lwt js_of_ocaml ];
+
+  propagatedBuildInputs = [ type_conv xmlm ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/samoht/ocaml-rpc;
+    description = "An RPC library for OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/rrd-transport/default.nix b/pkgs/development/ocaml-modules/rrd-transport/default.nix
new file mode 100644
index 000000000000..fc7693e2eda5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/rrd-transport/default.nix
@@ -0,0 +1,37 @@
+{stdenv, fetchurl, ocaml, cmdliner, crc, cstruct, findlib, gnt, xcp-idl, xcp-rrd, uri, re, cohttp, message-switch, xcp-inventory, io-page, lwt, xen, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-rrd-transport-0.7.2";
+  version = "0.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/rrd-transport/archive/0.7.2/ocaml-rrd-transport-0.7.2.tar.gz";
+    sha256 = "1sik59a35lswzsns1hmzhdyddgrm87ih03k2wyvhdg2624dv0hxg";
+  };
+
+  buildInputs = [ ocaml cmdliner cstruct findlib xcp-idl xcp-rrd uri re cohttp message-switch xcp-inventory io-page lwt xen libev ];
+
+  propagatedBuildInputs = [ crc gnt ];
+
+  configurePhase = ''
+    ocaml setup.ml -configure --destdir $out
+    '';
+
+  buildPhase = ''
+    ocaml setup.ml -build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/rrd-transport/;
+    description = "Shared-memory protocols for transmitting RRD data";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/rrdd-plugin/default.nix b/pkgs/development/ocaml-modules/rrdd-plugin/default.nix
new file mode 100644
index 000000000000..96ceef3a95c0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/rrdd-plugin/default.nix
@@ -0,0 +1,34 @@
+{stdenv, fetchurl, forkexecd, ocaml, findlib, rrd-transport, stdext, xcp-idl, xcp-rrd, xenstore, xenstore-clients, uri, re, cohttp, message-switch, xcp-inventory, xen, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-rrdd-plugin-0.6.1";
+  version = "0.6.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-rrdd-plugin/archive/0.6.1/ocaml-rrdd-plugin-0.6.1.tar.gz";
+    sha256 = "1qza2afg6dmfjxbhb8qdjs28p0mim4g8sdbjcm7722chd97yp39m";
+  };
+
+  buildInputs = [ forkexecd ocaml findlib stdext xcp-idl xcp-rrd xenstore xenstore-clients uri re cohttp message-switch xcp-inventory xen libev ];
+
+  propagatedBuildInputs = [ rrd-transport ];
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
+    homepage = https://github.com/xapi-project/ocaml-rrdd-plugin/;
+    description = "Plugin library for the XenServer RRD daemon";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/sha/default.nix b/pkgs/development/ocaml-modules/sha/default.nix
new file mode 100644
index 000000000000..c07d88f8f186
--- /dev/null
+++ b/pkgs/development/ocaml-modules/sha/default.nix
@@ -0,0 +1,31 @@
+{stdenv, fetchurl, ocaml, findlib}:
+
+stdenv.mkDerivation {
+  name = "ocaml-sha-1.9";
+  version = "1.9";
+
+  src = fetchurl {
+    url = "https://github.com/vincenthz/ocaml-sha/archive/ocaml-sha-v1.9/ocaml-sha-1.9.tar.gz";
+    sha256 = "1l48l310cl17jz8lxv787plbbhsahbhvh6q6h2hnrif2f68dv8fa";
+  };
+
+  buildInputs = [ ocaml findlib ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/vincenthz/ocaml-sha;
+    description = "OCaml SHA";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/shared-memory-ring/default.nix b/pkgs/development/ocaml-modules/shared-memory-ring/default.nix
new file mode 100644
index 000000000000..980809f39324
--- /dev/null
+++ b/pkgs/development/ocaml-modules/shared-memory-ring/default.nix
@@ -0,0 +1,31 @@
+{stdenv, fetchurl, ocaml, camlp4, cstruct, findlib, lwt, ounit, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-shared-memory-ring-1.1.0";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/shared-memory-ring/archive/1.1.0/ocaml-shared-memory-ring-1.1.0.tar.gz";
+    sha256 = "0cpbin6ciiy47fwnc2nwpglmgrzz4ckqf9m8i02kxl7dr8s7ka4k";
+  };
+
+  buildInputs = [ ocaml camlp4 cstruct findlib lwt ounit libev ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/shared-memory-ring/;
+    description = "OCaml implementation of Xen shared memory rings";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/stdext/default.nix b/pkgs/development/ocaml-modules/stdext/default.nix
new file mode 100644
index 000000000000..4a97cf895294
--- /dev/null
+++ b/pkgs/development/ocaml-modules/stdext/default.nix
@@ -0,0 +1,31 @@
+{stdenv, fetchurl, ocaml, fd-send-recv, findlib, uuidm, sexplib, backtrace}:
+
+stdenv.mkDerivation {
+  name = "ocaml-stdext-0.13.0";
+  version = "0.13.0";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/stdext/archive/v0.13.0/ocaml-stdext-0.13.0.tar.gz";
+    sha256 = "15ahh6bs2g10bhqxckxzv43mf9aw0wl04w8156dskynjc9f461if";
+  };
+
+  buildInputs = [ ocaml fd-send-recv findlib uuidm ];
+  propagatedBuildInputs = [ sexplib fd-send-recv backtrace ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    make install DESTDIR=$out
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/stdext;
+    description = "Deprecated misc library functions for OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
diff --git a/pkgs/development/ocaml-modules/tapctl/default.nix b/pkgs/development/ocaml-modules/tapctl/default.nix
new file mode 100644
index 000000000000..6588933fe30e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tapctl/default.nix
@@ -0,0 +1,36 @@
+{stdenv, fetchurl, forkexecd, ocaml, camlp4, findlib, rpc, stdext, uri, re, cohttp, message-switch, xcp-inventory }:
+
+stdenv.mkDerivation {
+  name = "ocaml-tapctl-0.9.2";
+  version = "0.9.2";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/tapctl/archive/v0.9.2/ocaml-tapctl-0.9.2.tar.gz";
+    sha256 = "0f0czz6609m77c2r5ibp1x48k4swkxvh20lr9ck31nx9y25rfr83";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib uri re cohttp message-switch xcp-inventory ];
+
+  propagatedBuildInputs = [ forkexecd rpc stdext ];
+
+  configurePhase = ''
+    ./configure
+    '';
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
+    homepage = https://github.com/xapi-project/tapctl;
+    description = "Manipulate running tapdisk instances";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/tar/default.nix b/pkgs/development/ocaml-modules/tar/default.nix
new file mode 100644
index 000000000000..3e35a1456dd0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tar/default.nix
@@ -0,0 +1,35 @@
+{stdenv, fetchurl, ocaml, camlp4, cstruct, findlib, lwt, ounit, re, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-tar-0.2.1";
+  version = "0.2.1";
+
+  src = fetchurl {
+    url = "https://github.com/djs55/ocaml-tar/archive/0.2.1/ocaml-tar-0.2.1.tar.gz";
+    sha256 = "08f1bncfy84blb2w1zfz74b14aq686j6x3xjblznghnc0qiggvjd";
+  };
+
+  buildInputs = [ ocaml camlp4 cstruct findlib lwt ounit re libev ];
+
+  configurePhase = ''
+    ocaml setup.ml -configure --destdir $out
+    '';
+
+  buildPhase = ''
+    ocaml setup.ml -build
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/djs55/ocaml-tar;
+    description = "OCaml parser and printer for tar-format data";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/testvmlib/default.nix b/pkgs/development/ocaml-modules/testvmlib/default.nix
new file mode 100644
index 000000000000..c055d4500636
--- /dev/null
+++ b/pkgs/development/ocaml-modules/testvmlib/default.nix
@@ -0,0 +1,37 @@
+{stdenv, fetchurl, ocaml, xen, camlp4, cmdliner, cohttp, cstruct, evtchn, findlib, gnt, io-page, ipaddr, lwt, mirage, mirage-types, rpc, vchan, xenstore, xenstore-clients, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-testvmlib-0.3";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/testvm-idl/archive/v0.3/ocaml-testvmlib-0.3.tar.gz";
+    sha256 = "1gc850lm33s3vdlwh8wl487bqlryik6kmvl4dj6z8ai9g2kmlwq9";
+  };
+
+  buildInputs = [ ocaml camlp4 cmdliner cstruct evtchn findlib gnt io-page ipaddr lwt mirage-types xenstore xenstore-clients xen vchan libev ];
+
+  propagatedBuildInputs = [ mirage cohttp rpc ];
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
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    make install
+    mkdir $out/bin
+    cp client.native $out/bin/mirage-testvm-cli
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/testvm-idl/;
+    description = "Mirage test VM library";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/vchan/default.nix b/pkgs/development/ocaml-modules/vchan/default.nix
new file mode 100644
index 000000000000..d04c50839c1a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/vchan/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, ocaml, camlp4, cmdliner, cstruct, evtchn, findlib, gnt, io-page, ipaddr, lwt, mirage-types, sexplib, xenstore, xenstore-clients, libev, xen}:
+
+stdenv.mkDerivation {
+  name = "ocaml-vchan-1.0.0";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/ocaml-vchan/archive/v1.0.0/ocaml-vchan-1.0.0.tar.gz";
+    sha256 = "0dhm10cq2kr5dix8s0k3ldq46i5hk19im75pi1lv0ii4cixkqrk8";
+  };
+
+  buildInputs = [ ocaml camlp4 cmdliner cstruct evtchn findlib gnt io-page ipaddr lwt mirage-types sexplib xenstore xenstore-clients libev xen ];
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
+    export OCAMLFIND_LDCONF=$OCAMLFIND_DESTDIR/ld.conf
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/mirage/ocaml-vchan/;
+    description = "OCaml implementation of the Xen Vchan protocol";
+    license = stdenv.lib.licenses.isc;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/vhd/default.nix b/pkgs/development/ocaml-modules/vhd/default.nix
new file mode 100644
index 000000000000..7773dda22836
--- /dev/null
+++ b/pkgs/development/ocaml-modules/vhd/default.nix
@@ -0,0 +1,39 @@
+{stdenv, fetchurl, ocaml, camlp4, cstruct, findlib, io-page, lwt, mirage-types, ounit, uuidm, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-vhd-0.7.2";
+  version = "0.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/djs55/ocaml-vhd/archive/v0.7.2/ocaml-vhd-0.7.2.tar.gz";
+    sha256 = "1g16ydavmr6v4lc6nhmrjvn3d40n2hqdn6in9x0g64753zhf5xdh";
+  };
+
+  buildInputs = [ ocaml camlp4 cstruct findlib io-page lwt ounit uuidm libev ];
+
+  propagatedBuildInputs = [ mirage-types ];
+
+  configurePhase = ''
+    if [ -x ./configure ]; then
+      ./configure
+    fi
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    mkdir -p $OCAMLFIND_DESTDIR $OCAMLFIND_DESTDIR/stublibs
+    ocaml setup.ml -install
+    '';
+
+  meta = {
+    homepage = https://github.com/djs55/ocaml-vhd;
+    description = "Pure OCaml library for reading, writing, streaming, converting vhd format files";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xcp-idl/default.nix b/pkgs/development/ocaml-modules/xcp-idl/default.nix
new file mode 100644
index 000000000000..7432870b9eb1
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xcp-idl/default.nix
@@ -0,0 +1,34 @@
+{stdenv, fetchurl, message-switch, ocaml, camlp4, cmdliner, cohttp, fd-send-recv, findlib, ounit, rpc, sexplib, xcp-inventory, xcp-rrd, xmlm, lwt, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xcp-idl-0.9.21";
+  version = "0.9.21";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xcp-idl/archive/v0.9.21/xcp-idl-0.9.21.tar.gz";
+    sha256 = "14d537cn6a9lmkrxad2gxlll2ix99qhr58w5z0dvdpcrmyqbkgf2";
+  };
+
+  buildInputs = [ message-switch ocaml camlp4 cmdliner cohttp fd-send-recv findlib ounit rpc sexplib xcp-inventory xcp-rrd xmlm lwt libev];
+
+  configurePhase = ''
+    ocaml setup.ml -configure
+    '';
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
+    homepage = https://github.com/xapi-project/xcp-idl;
+    description = "Common interface definitions for XCP services";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xcp-inventory/default.nix b/pkgs/development/ocaml-modules/xcp-inventory/default.nix
new file mode 100644
index 000000000000..71da0026c0cd
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xcp-inventory/default.nix
@@ -0,0 +1,39 @@
+{stdenv, fetchurl, ocaml, cmdliner, findlib, obuild, stdext, uuidm}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xcp-inventory-0.9.1";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xcp-inventory/archive/v0.9.1/xcp-inventory-0.9.1.tar.gz";
+    sha256 = "1gpyrqvagjw8vic3lswzx23pqzgb2yja4m9alnavbm9xfzcs20dz";
+  };
+
+  buildInputs = [ ocaml cmdliner findlib obuild ];
+
+  propagatedBuildInputs = [ stdext uuidm ];
+
+  configurePhase = ''
+    if [ -x ./configure ]; then
+      ./configure --default_inventory=$out/etc/xcp/inventory
+    fi
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install DESTDIR=$out/lib/ocaml
+    mkdir -p $out/etc/xcp
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xcp-inventory;
+    description = "OCaml library to read and write the XCP inventory file";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xcp-rrd/default.nix b/pkgs/development/ocaml-modules/xcp-rrd/default.nix
new file mode 100644
index 000000000000..54feca775fe9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xcp-rrd/default.nix
@@ -0,0 +1,43 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib, obuild, rpc, stdext, uuidm}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xcp-rrd-0.9.0";
+  version = "0.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xcp-rrd/archive/xcp-rrd-0.9.0/xcp-rrd-0.9.0.tar.gz";
+    sha256 = "020sjh1z6pljywkbxxpiw7sd31ply3mjs7sx65p31g8wcblvw87q";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib obuild ];
+
+  propagatedBuildInputs = [ rpc stdext uuidm ];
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
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xcp-rrd;
+    description = "Round-Robin Datasources in OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xen-api-client/default.nix b/pkgs/development/ocaml-modules/xen-api-client/default.nix
new file mode 100644
index 000000000000..eb90d6fe8cb1
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xen-api-client/default.nix
@@ -0,0 +1,35 @@
+{stdenv, fetchurl, ocaml, camlp4, cohttp, cstruct, findlib, lwt, ounit, rpc, uri, xmlm, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xen-api-client-0.9.7";
+  version = "0.9.7";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xen-api-client/archive/0.9.7/xen-api-client-0.9.7.tar.gz";
+    sha256 = "0zhgqj1raxmlxq6z2l5cwxhqkansk40j51jyn5piz9z9qvhad3lx";
+  };
+
+  buildInputs = [ ocaml camlp4 cohttp cstruct findlib lwt ounit rpc uri xmlm libev ];
+
+  configurePhase = ''
+    ocaml setup.ml -configure --disable-tests --enable-lwt
+    '';
+
+  buildPhase = ''
+    make
+    make doc
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xen-api-client;
+    description = "XenServer XenAPI Client Library for OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xen-api-libs-transitional/default.nix b/pkgs/development/ocaml-modules/xen-api-libs-transitional/default.nix
new file mode 100644
index 000000000000..92e493de3709
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xen-api-libs-transitional/default.nix
@@ -0,0 +1,34 @@
+{stdenv, fetchurl, forkexecd, ocaml, xen, camlp4, findlib, rpc, stdext, xcp-idl, xenstore, xenstore-clients, xmlm, uri, re, cohttp, message-switch, xcp-inventory, lwt}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xen-api-libs-transitional-0.9.7";
+  version = "0.9.7";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xen-api-libs-transitional/archive/v0.9.7/ocaml-xen-api-libs-transitional-0.9.7.tar.gz";
+    sha256 = "0prcn5m986rwiaf359l2ds0k27qs5afg1r78h8pl8x938zjflm0f";
+  };
+
+  buildInputs = [ forkexecd ocaml xenstore camlp4 findlib rpc stdext xcp-idl xenstore-clients xmlm uri re cohttp message-switch xcp-inventory lwt xen ];
+
+  configurePhase = ''
+    ./configure
+    '';
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install DESTDIR=$OCAMLFIND_DESTDIR
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xen-api-libs-transitional;
+    description = "Deprecated standard library extension for OCaml";
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xenops/default.nix b/pkgs/development/ocaml-modules/xenops/default.nix
new file mode 100644
index 000000000000..2ff95d4da0df
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xenops/default.nix
@@ -0,0 +1,33 @@
+{stdenv, fetchurl, ocaml, xen, camlp4, cmdliner, findlib, obuild, xcp-idl, xen-api-libs-transitional, xenstore, xenstore-clients, uri, re, cohttp, xmlm, rpc, message-switch, fd-send-recv, xcp-inventory, lwt}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xenops-0.9.6";
+  version = "0.9.6";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/xenops/archive/v0.9.6/ocaml-xenops-0.9.6.tar.gz";
+    sha256 = "0pgkdz1ym942xdkcmly9xbrxblvd3689yfglm1qflv8dgbirs1r5";
+  };
+
+  buildInputs = [ ocaml xenstore camlp4 cmdliner findlib obuild xcp-idl xen-api-libs-transitional xenstore-clients uri re cohttp xmlm rpc message-switch fd-send-recv xcp-inventory lwt xen ];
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
+    mkdir -p $out/bin
+    make install BINDIR=$out/bin
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/xenops;
+    description = "Low-level xen control operations OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xenstore-clients/default.nix b/pkgs/development/ocaml-modules/xenstore-clients/default.nix
new file mode 100644
index 000000000000..40da179d171f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xenstore-clients/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, ocaml, camlp4, findlib, lwt, xenstore, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xenstore-clients-0.9.3";
+  version = "0.9.3";
+
+  src = fetchurl {
+    url = "https://github.com/xapi-project/ocaml-xenstore-clients/archive/0.9.3/ocaml-xenstore-clients-0.9.3.tar.gz";
+    sha256 = "04dizhfps72333554znsk2nw424cfbsjqakzifhpq851im2zd7my";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib lwt xenstore libev ];
+
+  buildPhase = ''
+    make
+    '';
+
+  createFindlibDestdir = true;
+
+  installPhase = ''
+    make install DESTDIR=$out
+    '';
+
+  meta = {
+    homepage = https://github.com/xapi-project/ocaml-xenstore-clients;
+    description = "Unix xenstore clients for OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/xenstore/default.nix b/pkgs/development/ocaml-modules/xenstore/default.nix
new file mode 100644
index 000000000000..713b1bfd8162
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xenstore/default.nix
@@ -0,0 +1,36 @@
+{stdenv, fetchurl, ocaml, camlp4, cstruct, findlib, lwt, ounit, libev}:
+
+stdenv.mkDerivation {
+  name = "ocaml-xenstore-1.2.4";
+  version = "1.2.4";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/ocaml-xenstore/archive/1.2.4/ocaml-xenstore-1.2.4.tar.gz";
+    sha256 = "1acj6k095fkwpv5h8mpfp9g98n361ks2yq60cvblxaqxrb3014sg";
+  };
+
+  buildInputs = [ ocaml camlp4 findlib lwt ounit libev ];
+
+  propagatedBuildInputs = [ cstruct ];
+
+  configurePhase = ''
+    ocaml setup.ml -configure
+    '';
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
+    homepage = https://github.com/mirage/ocaml-xenstore;
+    description = "Xenstore protocol implementation in OCaml";
+    license = stdenv.lib.licenses.lgpl2;
+    maintainers = with stdenv.lib.maintainers; [ tstrobel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0126504a330c..f76f4264a4f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4195,6 +4195,98 @@ let
     inherit ocaml;
     buildOcaml = callPackage ../build-support/ocaml { };
 
+    fd-send-recv = callPackage ../development/ocaml-modules/fd-send-recv { };
+
+    inotify = callPackage ../development/ocaml-modules/inotify { };
+
+    libvirt = callPackage ../development/ocaml-modules/libvirt { };
+
+    obuild = callPackage ../development/ocaml-modules/obuild { };
+
+    oclock = callPackage ../development/ocaml-modules/oclock { };
+
+    omd = callPackage ../development/ocaml-modules/omd { };
+
+    pa-pipebang = callPackage ../development/ocaml-modules/pa-pipebang { };
+
+    sha = callPackage ../development/ocaml-modules/sha { };
+
+    cdrom = callPackage ../development/ocaml-modules/cdrom { };
+
+    dyntype = callPackage ../development/ocaml-modules/dyntype { };
+
+    netlink = callPackage ../development/ocaml-modules/netlink { };
+
+    opasswd = callPackage ../development/ocaml-modules/opasswd { };
+
+    stdext = callPackage ../development/ocaml-modules/stdext { };
+
+    netdev = callPackage ../development/ocaml-modules/netdev { };
+
+    rpc = callPackage ../development/ocaml-modules/rpc { };
+
+    xcp-idl = callPackage ../development/ocaml-modules/xcp-idl { };
+
+    xcp-inventory = callPackage ../development/ocaml-modules/xcp-inventory { };
+
+    cow = callPackage ../development/ocaml-modules/cow { };
+
+    crc = callPackage ../development/ocaml-modules/crc { };
+
+    nbd = callPackage ../development/ocaml-modules/nbd { };
+
+    qmp = callPackage ../development/ocaml-modules/qmp { };
+
+    shared-memory-ring = callPackage ../development/ocaml-modules/shared-memory-ring { };
+
+    tapctl = callPackage ../development/ocaml-modules/tapctl { };
+
+    tar = callPackage ../development/ocaml-modules/tar { };
+
+    xcp-rrd = callPackage ../development/ocaml-modules/xcp-rrd { };
+
+    xenstore = callPackage ../development/ocaml-modules/xenstore { };
+
+    backtrace = callPackage ../development/ocaml-modules/backtrace { };
+
+    evtchn = callPackage ../development/ocaml-modules/evtchn { xen = xen_xenServer; };
+
+    gnt = callPackage ../development/ocaml-modules/gnt { xen = xen_xenServer; };
+
+    mirage-types = callPackage ../development/ocaml-modules/mirage-types { };
+
+    xenstore-clients = callPackage ../development/ocaml-modules/xenstore-clients { };
+
+    mirage = callPackage ../development/ocaml-modules/mirage { };
+
+    mirage-clock-unix = callPackage ../development/ocaml-modules/mirage-clock-unix { };
+
+    mirage-clock-xen = callPackage ../development/ocaml-modules/mirage-clock-xen { };
+
+    vchan = callPackage ../development/ocaml-modules/vchan { xen = xen_xenServer; };
+
+    vhd = callPackage ../development/ocaml-modules/vhd { };
+
+    mirage-xen = callPackage ../development/ocaml-modules/mirage-xen { };
+
+    mirage-block-xen = callPackage ../development/ocaml-modules/mirage-block-xen { };
+
+    mirage-console-xen = callPackage ../development/ocaml-modules/mirage-console-xen { };
+
+    async-inotify = callPackage ../development/ocaml-modules/async-inotify { };
+
+    testvmlib = callPackage ../development/ocaml-modules/testvmlib { xen = xen_xenServer; };
+
+    xen-api-client = callPackage ../development/ocaml-modules/xen-api-client { };
+
+    rrd-transport = callPackage ../development/ocaml-modules/rrd-transport { xen = xen_xenServer; };
+
+    xen-api-libs-transitional = callPackage ../development/ocaml-modules/xen-api-libs-transitional { xen = xen_xenServer; };
+
+    rrdd-plugin = callPackage ../development/ocaml-modules/rrdd-plugin { xen = xen_xenServer; };
+
+    xenops = callPackage ../development/ocaml-modules/xenops { xen = xen_xenServer; };
+
     acgtk = callPackage ../applications/science/logic/acgtk { };
 
     alcotest = callPackage ../development/ocaml-modules/alcotest {};
