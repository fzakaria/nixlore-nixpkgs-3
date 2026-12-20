From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook-xsl-{nons,ns}: migrate aliases from all-packages to aliases.nix
Date: Sun, 20 Dec 2026 20:37:49 +0000
Message-ID: <605197.patch.7260dcb83d4b@nixpkgs.nixlore.dev>
In-Reply-To: <605197@nixpkgs.nixlore.dev>
References: <605197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605197/commits/7260dcb83d4b34cb5fc81feb036c3f56bd734bea
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docbook-xsl-{nons,ns}: fix eval error after migrating aliases to aliases.nix
---
 doc/doc-support/epub.nix                                  | 4 ++--
 nixos/doc/manual/default.nix                              | 4 ++--
 nixos/tests/containers-imperative.nix                     | 2 +-
 nixos/tests/installer.nix                                 | 2 +-
 nixos/tests/os-prober.nix                                 | 2 +-
 pkgs/by-name/ad/adcli/package.nix                         | 6 +++---
 pkgs/by-name/al/alacarte/package.nix                      | 4 ++--
 pkgs/by-name/ap/appstream-glib/package.nix                | 4 ++--
 pkgs/by-name/ap/apt/package.nix                           | 4 ++--
 pkgs/by-name/as/asciidoc/package.nix                      | 8 ++++----
 pkgs/by-name/au/autorevision/package.nix                  | 4 ++--
 pkgs/by-name/aw/awesome/package.nix                       | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-messages/package.nix    | 4 ++--
 pkgs/by-name/ba/babeltrace2/package.nix                   | 4 ++--
 pkgs/by-name/ba/bamf/package.nix                          | 4 ++--
 pkgs/by-name/bi/bibletime/package.nix                     | 6 +++---
 pkgs/by-name/bo/bochs/package.nix                         | 4 ++--
 pkgs/by-name/bu/bubblewrap/package.nix                    | 4 ++--
 pkgs/by-name/bu/budgie-session/package.nix                | 4 ++--
 pkgs/by-name/ca/cairo/package.nix                         | 4 ++--
 pkgs/by-name/cd/cdimgtools/package.nix                    | 4 ++--
 pkgs/by-name/cg/cgit/package.nix                          | 4 ++--
 pkgs/by-name/ch/chafa/package.nix                         | 4 ++--
 pkgs/by-name/co/cockpit/package.nix                       | 4 ++--
 pkgs/by-name/co/colord/package.nix                        | 8 ++++----
 pkgs/by-name/co/colordiff/package.nix                     | 4 ++--
 pkgs/by-name/co/comedilib/package.nix                     | 4 ++--
 pkgs/by-name/cp/cppcheck/package.nix                      | 6 +++---
 pkgs/by-name/cr/criu/package.nix                          | 6 +++---
 pkgs/by-name/cs/csound-manual/package.nix                 | 6 +++---
 pkgs/by-name/cv/cvs-fast-export/package.nix               | 4 ++--
 pkgs/by-name/de/debian-devscripts/package.nix             | 4 ++--
 pkgs/by-name/de/deutex/package.nix                        | 4 ++--
 pkgs/by-name/dr/dracut/package.nix                        | 4 ++--
 pkgs/by-name/dr/drbd/package.nix                          | 4 ++--
 pkgs/by-name/el/elogind/package.nix                       | 8 ++++----
 pkgs/by-name/fl/flatpak-builder/package.nix               | 4 ++--
 pkgs/by-name/gc/gcab/package.nix                          | 4 ++--
 pkgs/by-name/gi/gigedit/package.nix                       | 4 ++--
 pkgs/by-name/gi/git-crypt/package.nix                     | 4 ++--
 pkgs/by-name/gi/git-remote-hg/package.nix                 | 4 ++--
 pkgs/by-name/gi/git/package.nix                           | 4 ++--
 pkgs/by-name/gn/gnome-session/package.nix                 | 4 ++--
 pkgs/by-name/gn/gnome-settings-daemon48/package.nix       | 4 ++--
 pkgs/by-name/gp/gpsbabel/package.nix                      | 4 ++--
 pkgs/by-name/gp/gpscorrelate/package.nix                  | 4 ++--
 pkgs/by-name/gr/graphene/package.nix                      | 4 ++--
 pkgs/by-name/gu/gucharmap/package.nix                     | 4 ++--
 pkgs/by-name/gu/guilt/package.nix                         | 4 ++--
 pkgs/by-name/gu/gupnp-igd/package.nix                     | 4 ++--
 pkgs/by-name/gv/gvfs/package.nix                          | 4 ++--
 pkgs/by-name/i3/i3/package.nix                            | 4 ++--
 pkgs/by-name/i3/i3status/package.nix                      | 4 ++--
 pkgs/by-name/ig/igraph/package.nix                        | 4 ++--
 pkgs/by-name/im/ima-evm-utils/package.nix                 | 4 ++--
 pkgs/by-name/im/imagination/package.nix                   | 4 ++--
 pkgs/by-name/im/imv/package.nix                           | 4 ++--
 pkgs/by-name/in/intel-gpu-tools/package.nix               | 4 ++--
 pkgs/by-name/ip/ip2unix/package.nix                       | 4 ++--
 pkgs/by-name/ir/irker/package.nix                         | 4 ++--
 pkgs/by-name/ki/kid3/package.nix                          | 6 +++---
 pkgs/by-name/km/kmscon/package.nix                        | 4 ++--
 pkgs/by-name/la/lastpass-cli/package.nix                  | 4 ++--
 pkgs/by-name/ld/ldmtool/package.nix                       | 4 ++--
 pkgs/by-name/li/libaccounts-glib/package.nix              | 4 ++--
 pkgs/by-name/li/libblockdev/package.nix                   | 4 ++--
 pkgs/by-name/li/libbytesize/package.nix                   | 4 ++--
 pkgs/by-name/li/libchamplain_libsoup3/package.nix         | 4 ++--
 pkgs/by-name/li/libdatovka/package.nix                    | 6 +++---
 pkgs/by-name/li/libdazzle/package.nix                     | 4 ++--
 pkgs/by-name/li/libfsm/package.nix                        | 4 ++--
 pkgs/by-name/li/libhandy_0/package.nix                    | 4 ++--
 pkgs/by-name/li/libical/package.nix                       | 2 +-
 pkgs/by-name/li/libieee1284/package.nix                   | 4 ++--
 pkgs/by-name/li/libinfinity/package.nix                   | 4 ++--
 pkgs/by-name/li/libinsane/package.nix                     | 4 ++--
 pkgs/by-name/li/libisds/package.nix                       | 6 +++---
 pkgs/by-name/li/libnice/package.nix                       | 4 ++--
 pkgs/by-name/li/libnma/package.nix                        | 4 ++--
 pkgs/by-name/li/libosinfo/package.nix                     | 4 ++--
 pkgs/by-name/li/libpsl/package.nix                        | 4 ++--
 pkgs/by-name/li/libreswan/package.nix                     | 4 ++--
 pkgs/by-name/li/libsignon-glib/package.nix                | 4 ++--
 pkgs/by-name/li/libtraceevent/package.nix                 | 4 ++--
 pkgs/by-name/li/libtracefs/package.nix                    | 4 ++--
 pkgs/by-name/li/libunique3/package.nix                    | 4 ++--
 pkgs/by-name/li/libwnck/package.nix                       | 4 ++--
 pkgs/by-name/li/libxklavier/package.nix                   | 4 ++--
 pkgs/by-name/li/linux-pam/package.nix                     | 4 ++--
 pkgs/by-name/ls/lsyncd/package.nix                        | 4 ++--
 pkgs/by-name/lx/lxappearance/package.nix                  | 4 ++--
 pkgs/by-name/lx/lxrandr/package.nix                       | 4 ++--
 pkgs/by-name/lx/lxsession/package.nix                     | 4 ++--
 pkgs/by-name/lx/lxterminal/package.nix                    | 4 ++--
 pkgs/by-name/mk/mkvtoolnix/package.nix                    | 6 +++---
 pkgs/by-name/mo/moreutils/package.nix                     | 6 +++---
 pkgs/by-name/mo/morse-linux/package.nix                   | 4 ++--
 pkgs/by-name/mo/mosquitto/package.nix                     | 6 +++---
 pkgs/by-name/ne/neomutt/package.nix                       | 6 +++---
 pkgs/by-name/ne/networkmanager/package.nix                | 4 ++--
 pkgs/by-name/nf/nftables/package.nix                      | 4 ++--
 pkgs/by-name/ni/ninja/package.nix                         | 4 ++--
 pkgs/by-name/ni/nix-prefetch/package.nix                  | 4 ++--
 pkgs/by-name/of/offlineimap/package.nix                   | 4 ++--
 pkgs/by-name/op/openafs/package.nix                       | 4 ++--
 pkgs/by-name/op/opensc/package.nix                        | 4 ++--
 pkgs/by-name/op/opensp/package.nix                        | 4 ++--
 pkgs/by-name/pa/pacemaker/package.nix                     | 4 ++--
 pkgs/by-name/pa/partclone/package.nix                     | 6 +++---
 pkgs/by-name/pa/pastebinit/package.nix                    | 4 ++--
 pkgs/by-name/pa/pax-utils/package.nix                     | 4 ++--
 pkgs/by-name/pe/perf/package.nix                          | 4 ++--
 pkgs/by-name/pg/pg_checksums/package.nix                  | 4 ++--
 pkgs/by-name/pi/picom/package.nix                         | 4 ++--
 pkgs/by-name/pi/pixz/package.nix                          | 4 ++--
 pkgs/by-name/pl/playerctl/package.nix                     | 4 ++--
 pkgs/by-name/qd/qdmr/package.nix                          | 4 ++--
 pkgs/by-name/qu/qutebrowser/package.nix                   | 4 ++--
 pkgs/by-name/ra/rabbitmq-server/package.nix               | 4 ++--
 pkgs/by-name/ro/roxterm/package.nix                       | 4 ++--
 pkgs/by-name/rp/rpm-ostree/package.nix                    | 4 ++--
 pkgs/by-name/sa/saldl/package.nix                         | 4 ++--
 pkgs/by-name/se/secilc/package.nix                        | 4 ++--
 pkgs/by-name/sh/shadow/package.nix                        | 4 ++--
 pkgs/by-name/sh/shadowsocks-libev/package.nix             | 4 ++--
 pkgs/by-name/sn/snapper/package.nix                       | 4 ++--
 pkgs/by-name/ss/sssd/package.nix                          | 4 ++--
 pkgs/by-name/st/stgit/package.nix                         | 8 ++++----
 pkgs/by-name/sy/syslogng/package.nix                      | 4 ++--
 pkgs/by-name/sy/system-config-printer/package.nix         | 4 ++--
 pkgs/by-name/sy/systemd-bootchart/package.nix             | 4 ++--
 pkgs/by-name/tg/tgt/package.nix                           | 4 ++--
 pkgs/by-name/th/thunar-unwrapped/package.nix              | 4 ++--
 pkgs/by-name/ti/tig/package.nix                           | 4 ++--
 pkgs/by-name/tr/trace-cmd/package.nix                     | 6 +++---
 pkgs/by-name/ud/udisks/package.nix                        | 4 ++--
 pkgs/by-name/un/unclutter-xfixes/package.nix              | 4 ++--
 pkgs/by-name/us/usbguard/package.nix                      | 4 ++--
 pkgs/by-name/vi/viking/package.nix                        | 4 ++--
 pkgs/by-name/vi/virtualbox/package.nix                    | 4 ++--
 pkgs/by-name/wa/wayland/package.nix                       | 6 +++---
 pkgs/by-name/xd/xdg-user-dirs/package.nix                 | 4 ++--
 pkgs/by-name/xd/xdg-utils/package.nix                     | 4 ++--
 pkgs/by-name/xf/xfburn/package.nix                        | 4 ++--
 pkgs/by-name/xf/xfce4-dev-tools/package.nix               | 4 ++--
 pkgs/by-name/xf/xfce4-exo/package.nix                     | 4 ++--
 pkgs/by-name/xf/xfce4-terminal/package.nix                | 4 ++--
 pkgs/by-name/xm/xmlto/package.nix                         | 1 -
 pkgs/by-name/xv/xviewer/package.nix                       | 4 ++--
 pkgs/by-name/yu/yubico-pam/package.nix                    | 4 ++--
 pkgs/by-name/zb/zbar/package.nix                          | 4 ++--
 pkgs/development/haskell-modules/configuration-nix.nix    | 2 +-
 pkgs/development/libraries/drumstick/default.nix          | 4 ++--
 .../libraries/kde-frameworks/kdoctools/default.nix        | 4 ++--
 pkgs/development/perl-modules/Po4a/default.nix            | 8 ++++----
 pkgs/os-specific/linux/iputils/default.nix                | 4 ++--
 pkgs/os-specific/linux/kmod/default.nix                   | 4 ++--
 pkgs/os-specific/linux/systemd/default.nix                | 4 ++--
 pkgs/servers/samba/4.x.nix                                | 4 ++--
 pkgs/tools/package-management/packagekit/default.nix      | 4 ++--
 pkgs/top-level/aliases.nix                                | 2 ++
 pkgs/top-level/all-packages.nix                           | 4 ----
 162 files changed, 340 insertions(+), 343 deletions(-)

diff --git a/doc/doc-support/epub.nix b/doc/doc-support/epub.nix
index a77c9d5dd6f8..dfcd5c528451 100644
--- a/doc/doc-support/epub.nix
+++ b/doc/doc-support/epub.nix
@@ -2,7 +2,7 @@
 {
   lib,
   runCommand,
-  docbook_xsl_ns,
+  docbook-xsl-ns,
   libxslt,
   zip,
 }:
@@ -45,7 +45,7 @@ runCommand "manual.epub"
       --param chapter.autolabel 0 \
       --nonet \
       --output scratch/ \
-      ${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl \
+      ${docbook-xsl-ns}/xml/xsl/docbook/epub/docbook.xsl \
       -
 
     echo "application/epub+zip" > mimetype
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index cd334948d4f3..7ae644853123 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  inherit (pkgs) buildPackages runCommand docbook_xsl_ns;
+  inherit (pkgs) buildPackages runCommand docbook-xsl-ns;
 
   inherit (pkgs.lib)
     evalModules
@@ -300,7 +300,7 @@ rec {
         printf "%s" "$doc" | xsltproc \
           --param chapter.autolabel 0 \
           --nonet --xinclude --output $dst/epub/ \
-          ${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl \
+          ${docbook-xsl-ns}/xml/xsl/docbook/epub/docbook.xsl \
           -
 
         echo "application/epub+zip" > mimetype
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index c3943f8ef8d9..71ad30dd1048 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -72,7 +72,7 @@ test@{
           texinfo
           docbook5
           libxml2
-          docbook_xsl_ns
+          docbook-xsl-ns
           lndir
           documentation-highlighter
           perlPackages.ConfigIniFiles
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 0aa9bd95e2bf..bc3e30260894 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -738,7 +738,7 @@ let
                   brotli.lib
                   desktop-file-utils
                   docbook5
-                  docbook_xsl_ns
+                  docbook-xsl-ns
                   hello
                   kbd.dev
                   kmod.dev
diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index 07f5fa52aebb..3beb24b18685 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -98,7 +98,7 @@ import ./make-test-python.nix (
             brotli.lib
             desktop-file-utils
             docbook5
-            docbook_xsl_ns
+            docbook-xsl-ns
             hello
             kbd.dev
             kmod.dev
diff --git a/pkgs/by-name/ad/adcli/package.nix b/pkgs/by-name/ad/adcli/package.nix
index 8bd14443b69b..915151a16c8c 100644
--- a/pkgs/by-name/ad/adcli/package.nix
+++ b/pkgs/by-name/ad/adcli/package.nix
@@ -4,7 +4,7 @@
   autoreconfHook,
   cyrus_sasl,
   docbook_xml_dtd_43,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchFromGitLab,
   libkrb5,
   libxslt,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
-    docbook_xsl
+    docbook-xsl-nons
     libxslt # xsltproc
     pkg-config
     util-linux
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace doc/Makefile.am \
       --replace-fail 'http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl' \
-                     '${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl'
+                     '${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl'
 
     function patch_docbook() {
       substituteInPlace $1 \
diff --git a/pkgs/by-name/al/alacarte/package.nix b/pkgs/by-name/al/alacarte/package.nix
index 4257eacdc176..4ac983735da4 100644
--- a/pkgs/by-name/al/alacarte/package.nix
+++ b/pkgs/by-name/al/alacarte/package.nix
@@ -12,7 +12,7 @@
   gnome-menus,
   glib,
   gtk3,
-  docbook_xsl,
+  docbook-xsl-nons,
   nix-update-script,
 }:
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -54,7 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # so we substitute it with the docbook.xsl in already in nixpkgs
   preConfigure = ''
     substituteInPlace man/Makefile.am \
-      --replace-fail "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
+      --replace-fail "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl"
   '';
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
index cd38a4762c8f..c0b47354e1c0 100644
--- a/pkgs/by-name/ap/appstream-glib/package.nix
+++ b/pkgs/by-name/ap/appstream-glib/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   replaceVars,
   docbook_xml_dtd_42,
-  docbook_xsl,
+  docbook-xsl-nons,
   fontconfig,
   freetype,
   gdk-pixbuf,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_42
-    docbook_xsl
+    docbook-xsl-nons
     gettext
     gobject-introspection
     gperf
diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index 455908be0c5f..1298d87d51f7 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -7,7 +7,7 @@
   curl,
   db,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   doxygen,
   dpkg,
   gettext,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeOptionType "filepath" "BERKELEY_INCLUDE_DIRS" "${lib.getDev db}/include")
     (lib.cmakeOptionType "filepath" "DPKG_DATADIR" "${dpkg}/share/dpkg")
-    (lib.cmakeOptionType "filepath" "DOCBOOK_XSL" "${docbook_xsl}/share/xml/docbook-xsl")
+    (lib.cmakeOptionType "filepath" "DOCBOOK_XSL" "${docbook-xsl-nons}/share/xml/docbook-xsl")
     (lib.cmakeFeature "DROOT_GROUP" "root")
     (lib.cmakeBool "USE_NLS" withNLS)
     (lib.cmakeBool "WITH_DOC" withDocs)
diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
index 6568f5319bc8..cf43c20a4bcf 100644
--- a/pkgs/by-name/as/asciidoc/package.nix
+++ b/pkgs/by-name/as/asciidoc/package.nix
@@ -19,8 +19,8 @@
   lilypond,
   libxml2,
   docbook_xml_dtd_45,
-  docbook_xsl_ns,
-  docbook_xsl,
+  docbook-xsl-ns,
+  docbook-xsl-nons,
   fop,
   epubcheck,
   gnused,
@@ -256,7 +256,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
         # cannot find their neighbours (e.g. pdflatex doesn't find mktextfm).
         # We can remove PATH= when those impurities are fixed.
         # TODO: Is this still necessary when using texlive?
-        sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml', PATH='${
+        sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook-xsl-ns}/xml/xsl/docbook/catalog.xml ${docbook-xsl-nons}/xml/xsl/docbook/catalog.xml', PATH='${
           lib.makeBinPath [
             texlive
             coreutils
@@ -275,7 +275,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       ''
     else
       ''
-        sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml', **(dict(filter(lambda v: v[0] == 'SOURCE_DATE_EPOCH', os.environ.items()))))|" \
+        sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook-xsl-ns}/xml/xsl/docbook/catalog.xml ${docbook-xsl-nons}/xml/xsl/docbook/catalog.xml', **(dict(filter(lambda v: v[0] == 'SOURCE_DATE_EPOCH', os.environ.items()))))|" \
             -e "s|^XSLTPROC =.*|XSLTPROC = '${lib.getExe' libxslt "xsltproc"}'|" \
             -e "s|^XMLLINT =.*|XMLLINT = '${lib.getExe' libxml2 "xmllint"}'|" \
             -i asciidoc/a2x.py
diff --git a/pkgs/by-name/au/autorevision/package.nix b/pkgs/by-name/au/autorevision/package.nix
index 3920225f2187..2fb7f7eba7e4 100644
--- a/pkgs/by-name/au/autorevision/package.nix
+++ b/pkgs/by-name/au/autorevision/package.nix
@@ -7,7 +7,7 @@
   libxml2,
   docbook_xml_dtd_45,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   diffutils,
   coreutils,
   gnugrep,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     docbook_xml_dtd_45
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   # Shebang of autorevision
diff --git a/pkgs/by-name/aw/awesome/package.nix b/pkgs/by-name/aw/awesome/package.nix
index 7b986576c001..6b329b79d8af 100644
--- a/pkgs/by-name/aw/awesome/package.nix
+++ b/pkgs/by-name/aw/awesome/package.nix
@@ -32,7 +32,7 @@
   doxygen,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   findXMLCatalogs,
   libxkbcommon,
   xcbutilxrm,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     pkg-config
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     findXMLCatalogs
     asciidoctor
     gobject-introspection
diff --git a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
index 4024cdc12f6f..0ec8ee81d380 100644
--- a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
@@ -9,7 +9,7 @@
   cmake,
   dbus-test-runner,
   withDocumentation ? true,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   glib,
   gobject-introspection,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ]
   ++ lib.optionals withDocumentation [
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     gtk-doc
   ];
diff --git a/pkgs/by-name/ba/babeltrace2/package.nix b/pkgs/by-name/ba/babeltrace2/package.nix
index 131f57d81412..98be46bdceb4 100644
--- a/pkgs/by-name/ba/babeltrace2/package.nix
+++ b/pkgs/by-name/ba/babeltrace2/package.nix
@@ -12,7 +12,7 @@
   asciidoc,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   enablePython ? false,
   python ? null,
   pythonPackages ? null,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     asciidoc
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
   ]
   ++ lib.optionals enablePython [
     swig
diff --git a/pkgs/by-name/ba/bamf/package.nix b/pkgs/by-name/ba/bamf/package.nix
index 4231719ddf11..3af2e161f620 100644
--- a/pkgs/by-name/ba/bamf/package.nix
+++ b/pkgs/by-name/ba/bamf/package.nix
@@ -14,7 +14,7 @@
   libstartup_notification,
   gobject-introspection,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   xorg-server,
   dbus,
   python3,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.pythonOnBuildForHost.withPackages (ps: with ps; [ lxml ])) # Tests
     autoreconfHook
     dbus
-    docbook_xsl
+    docbook-xsl-nons
     gnome-common
     gobject-introspection
     gtk-doc # required for autoreconfHook, even when `withDocs = false`
diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index 327937c4d8b2..ac6ee16021cf 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -4,7 +4,7 @@
   clucene-core_2,
   cmake,
   docbook_xml_dtd_45,
-  docbook_xsl_ns,
+  docbook-xsl-ns,
   fetchFromGitHub,
   gettext,
   libxslt,
@@ -62,8 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_HOWTO_PDF" false)
     (lib.cmakeBool "BUILD_HANDBOOK_PDF" false)
-    (lib.cmakeFeature "BT_DOCBOOK_XSL_HTML_CHUNK_XSL" "${docbook_xsl_ns}/share/xml/docbook-xsl-ns/html/chunk.xsl")
-    (lib.cmakeFeature "BT_DOCBOOK_XSL_PDF_DOCBOOK_XSL" "${docbook_xsl_ns}/share/xml/docbook-xsl-ns/html/chunk.xsl")
+    (lib.cmakeFeature "BT_DOCBOOK_XSL_HTML_CHUNK_XSL" "${docbook-xsl-ns}/share/xml/docbook-xsl-ns/html/chunk.xsl")
+    (lib.cmakeFeature "BT_DOCBOOK_XSL_PDF_DOCBOOK_XSL" "${docbook-xsl-ns}/share/xml/docbook-xsl-ns/html/chunk.xsl")
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
index 3cac7ca48134..7c5b0153e652 100644
--- a/pkgs/by-name/bo/bochs/package.nix
+++ b/pkgs/by-name/bo/bochs/package.nix
@@ -3,7 +3,7 @@
   SDL2,
   curl,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchurl,
   gtk3,
   libGL,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libtool
     pkg-config
   ];
diff --git a/pkgs/by-name/bu/bubblewrap/package.nix b/pkgs/by-name/bu/bubblewrap/package.nix
index f237b4e10f6f..c97cca81e586 100644
--- a/pkgs/by-name/bu/bubblewrap/package.nix
+++ b/pkgs/by-name/bu/bubblewrap/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   meson,
   ninja,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
     meson
     ninja
diff --git a/pkgs/by-name/bu/budgie-session/package.nix b/pkgs/by-name/bu/budgie-session/package.nix
index 6fb2af98a784..c42fa90dc684 100644
--- a/pkgs/by-name/bu/budgie-session/package.nix
+++ b/pkgs/by-name/bu/budgie-session/package.nix
@@ -16,7 +16,7 @@
   json-glib,
   libice,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   python3,
   libxslt,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     xmlto
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_412
     python3
     dbus # for DTD
diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 8c83fcb8aa70..7252c9df4bec 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -8,7 +8,7 @@
   ninja,
   pkg-config,
   python3,
-  docbook_xsl,
+  docbook-xsl-nons,
   fontconfig,
   freetype,
   libpng,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (
     ];
 
     buildInputs = [
-      docbook_xsl
+      docbook-xsl-nons
       lzo
     ];
 
diff --git a/pkgs/by-name/cd/cdimgtools/package.nix b/pkgs/by-name/cd/cdimgtools/package.nix
index 462b46d77952..21c0e8e2ccb1 100644
--- a/pkgs/by-name/cd/cdimgtools/package.nix
+++ b/pkgs/by-name/cd/cdimgtools/package.nix
@@ -11,7 +11,7 @@
   asciidoc,
   xmlto,
   source-highlight,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     perlPackages.PodPerldoc
     xmlto
     source-highlight
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
   ];
 
diff --git a/pkgs/by-name/cg/cgit/package.nix b/pkgs/by-name/cg/cgit/package.nix
index e56eace373ec..0ffd382eb312 100644
--- a/pkgs/by-name/cg/cgit/package.nix
+++ b/pkgs/by-name/cg/cgit/package.nix
@@ -8,7 +8,7 @@
   libxml2,
   libxslt,
   luajit,
-  docbook_xsl,
+  docbook-xsl-nons,
   pkg-config,
   coreutils,
   gnused,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libxslt
     luajit
-    docbook_xsl
+    docbook-xsl-nons
   ];
   pythonPath = with python3Packages; [
     pygments
diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 01cff1a50e09..eb9dc20bd67b 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -15,7 +15,7 @@
   libxslt,
   libxml2,
   docbook_xml_dtd_412,
-  docbook_xsl,
+  docbook-xsl-nons,
   glib,
   pkgConfigCheckHook,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     libxml2
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
     installShellFiles
   ];
 
diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index 2682c6eea06d..b54f220dd048 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -9,7 +9,7 @@
   coreutils,
   dbus,
   docbook_xml_dtd_43,
-  docbook_xsl,
+  docbook-xsl-nons,
   findutils,
   gettext,
   git,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     makeWrapper
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     findutils
     gettext
     git
diff --git a/pkgs/by-name/co/colord/package.nix b/pkgs/by-name/co/colord/package.nix
index 64ace846a039..fd33e9187c33 100644
--- a/pkgs/by-name/co/colord/package.nix
+++ b/pkgs/by-name/co/colord/package.nix
@@ -25,8 +25,8 @@
   wrapGAppsNoGuiHook,
   shared-mime-info,
   sane-backends,
-  docbook_xsl,
-  docbook_xsl_ns,
+  docbook-xsl-nons,
+  docbook-xsl-ns,
   docbook_xml_dtd_412,
   gtk-doc,
   libxslt,
@@ -81,8 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_412
-    docbook_xsl
-    docbook_xsl_ns
+    docbook-xsl-nons
+    docbook-xsl-ns
     gettext
     gobject-introspection
     gtk-doc
diff --git a/pkgs/by-name/co/colordiff/package.nix b/pkgs/by-name/co/colordiff/package.nix
index 17def3b74ae0..dc04a1d681a1 100644
--- a/pkgs/by-name/co/colordiff/package.nix
+++ b/pkgs/by-name/co/colordiff/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   docbook_xml_dtd_412,
-  docbook_xsl,
+  docbook-xsl-nons,
   perl,
   w3m-batch,
   xmlto,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
     perl
     w3m-batch
     xmlto
diff --git a/pkgs/by-name/co/comedilib/package.nix b/pkgs/by-name/co/comedilib/package.nix
index 2739899d7043..a84f54639a75 100644
--- a/pkgs/by-name/co/comedilib/package.nix
+++ b/pkgs/by-name/co/comedilib/package.nix
@@ -7,7 +7,7 @@
   flex,
   bison,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_44,
   swig,
   perl,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     swig
     xmlto
     docbook_xml_dtd_44
-    docbook_xsl
+    docbook-xsl-nons
     python3
     perl
     udevCheckHook
diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
index 448348d72405..391703a725e5 100644
--- a/pkgs/by-name/cp/cppcheck/package.nix
+++ b/pkgs/by-name/cp/cppcheck/package.nix
@@ -5,7 +5,7 @@
 
   # nativeBuildInputs
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   installShellFiles,
   libxslt,
   pkg-config,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     installShellFiles
     libxslt
     pkg-config
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postBuild = ''
-    make DB2MAN=${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl man
+    make DB2MAN=${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl man
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/cr/criu/package.nix b/pkgs/by-name/cr/criu/package.nix
index 9c6758912e23..ca6c637fd3b6 100644
--- a/pkgs/by-name/cr/criu/package.nix
+++ b/pkgs/by-name/cr/criu/package.nix
@@ -7,7 +7,7 @@
   asciidoc,
   iptables,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   libpaper,
   libnl,
   libcap,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     xmlto
     libpaper
-    docbook_xsl
+    docbook-xsl-nons
     which
     makeWrapper
     docbook_xml_dtd_45
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace ./Documentation/Makefile \
       --replace-fail "2>/dev/null" "" \
-      --replace-fail "-m custom.xsl" "-m custom.xsl --skip-validation -x ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
+      --replace-fail "-m custom.xsl" "-m custom.xsl --skip-validation -x ${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl"
     substituteInPlace ./Makefile \
       --replace-fail "head-name := \$(shell git tag -l v\$(CRIU_VERSION))" "head-name = ${finalAttrs.version}.0"
     substituteInPlace ./images/Makefile \
diff --git a/pkgs/by-name/cs/csound-manual/package.nix b/pkgs/by-name/cs/csound-manual/package.nix
index a6e58ebb6a4a..c0bdb3def4f4 100644
--- a/pkgs/by-name/cs/csound-manual/package.nix
+++ b/pkgs/by-name/cs/csound-manual/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   python3,
   libxslt,
@@ -27,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     libxslt.bin
-    docbook_xsl
+    docbook-xsl-nons
     python3
     python3.pkgs.pygments
   ];
 
   buildPhase = ''
-    make XSL_BASE_PATH=${docbook_xsl}/share/xml/docbook-xsl html-dist
+    make XSL_BASE_PATH=${docbook-xsl-nons}/share/xml/docbook-xsl html-dist
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/cv/cvs-fast-export/package.nix b/pkgs/by-name/cv/cvs-fast-export/package.nix
index fc0270dd291a..2ab1e46e10e2 100644
--- a/pkgs/by-name/cv/cvs-fast-export/package.nix
+++ b/pkgs/by-name/cv/cvs-fast-export/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   asciidoc,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   coreutils,
   cvs,
   diffutils,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = [
-    "XML_CATALOG_FILES=${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml"
+    "XML_CATALOG_FILES=${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook-xsl-nons}/xml/xsl/docbook/catalog.xml"
     "LIBS="
     "prefix=$(out)"
   ];
diff --git a/pkgs/by-name/de/debian-devscripts/package.nix b/pkgs/by-name/de/debian-devscripts/package.nix
index 62971a600963..87d65b2953b8 100644
--- a/pkgs/by-name/de/debian-devscripts/package.nix
+++ b/pkgs/by-name/de/debian-devscripts/package.nix
@@ -5,7 +5,7 @@
   xz,
   dpkg,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   makeWrapper,
   writeShellScript,
   python3Packages,
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
       -e "s@sensible-editor@${sensible-editor}@g" \
       -e "s@(^|\W)/bin/bash@\1${stdenv.shell}@g" \
       -i {} +
-    sed -e "s@/usr/share/sgml/[^ ]*/manpages/docbook.xsl@${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl@" -i scripts/Makefile
+    sed -e "s@/usr/share/sgml/[^ ]*/manpages/docbook.xsl@${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl@" -i scripts/Makefile
     sed -r \
       -e "s@/usr( |$|/)@$out\\1@g" \
       -e "s@/etc( |$|/)@$out/etc\\1@g" \
diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
index 5c18dace0b94..0a14a36475b0 100644
--- a/pkgs/by-name/de/deutex/package.nix
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -5,7 +5,7 @@
   asciidoc,
   autoreconfHook,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libpng,
   libxml2,
   libxslt,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     # a2x, for the man page
     asciidoc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxml2
     libxslt
 
diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
index 57f85726ecc6..c9e7401df717 100644
--- a/pkgs/by-name/dr/dracut/package.nix
+++ b/pkgs/by-name/dr/dracut/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   asciidoctor,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   bash,
   kmod,
   binutils,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     asciidoctor
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/dr/drbd/package.nix b/pkgs/by-name/dr/drbd/package.nix
index 1f571f590584..0345d358bc92 100644
--- a/pkgs/by-name/dr/drbd/package.nix
+++ b/pkgs/by-name/dr/drbd/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   docbook_xml_dtd_44,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   asciidoctor,
   fetchurl,
   flex,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     flex
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     asciidoctor
     keyutils
     udevCheckHook
diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
index c73a4af5a9fa..799e3749008f 100644
--- a/pkgs/by-name/el/elogind/package.nix
+++ b/pkgs/by-name/el/elogind/package.nix
@@ -23,8 +23,8 @@
   libxslt,
   python3Packages,
   docbook5,
-  docbook_xsl,
-  docbook_xsl_ns,
+  docbook-xsl-nons,
+  docbook-xsl-ns,
   docbook_xml_dtd_42,
   docbook_xml_dtd_45,
   udevCheckHook,
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     libxslt.bin # xsltproc
     docbook5
-    docbook_xsl
-    docbook_xsl_ns
+    docbook-xsl-nons
+    docbook-xsl-ns
     docbook_xml_dtd_42
     docbook_xml_dtd_45 # needed for docbook without Internet
 
diff --git a/pkgs/by-name/fl/flatpak-builder/package.nix b/pkgs/by-name/fl/flatpak-builder/package.nix
index 97c69d818e29..280345d90104 100644
--- a/pkgs/by-name/fl/flatpak-builder/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
 
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   gettext,
   libxml2,
   libxslt,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     gettext
     libxml2
     libxslt
diff --git a/pkgs/by-name/gc/gcab/package.nix b/pkgs/by-name/gc/gcab/package.nix
index 1b391cb5efd9..221a7b6b1e95 100644
--- a/pkgs/by-name/gc/gcab/package.nix
+++ b/pkgs/by-name/gc/gcab/package.nix
@@ -5,7 +5,7 @@
   gettext,
   gobject-introspection,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   pkg-config,
   meson,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     gobject-introspection
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_43
   ];
 
diff --git a/pkgs/by-name/gi/gigedit/package.nix b/pkgs/by-name/gi/gigedit/package.nix
index a130f0d085a6..8d3a6c1b2174 100644
--- a/pkgs/by-name/gi/gigedit/package.nix
+++ b/pkgs/by-name/gi/gigedit/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
   which,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   gtkmm3,
   libgig,
   libsndfile,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     gtkmm3
     libgig
     libsndfile
diff --git a/pkgs/by-name/gi/git-crypt/package.nix b/pkgs/by-name/gi/git-crypt/package.nix
index 13e5c6a10fe2..f39527a874b0 100644
--- a/pkgs/by-name/gi/git-crypt/package.nix
+++ b/pkgs/by-name/gi/git-crypt/package.nix
@@ -7,7 +7,7 @@
   lib,
   stdenv,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "ENABLE_MAN=yes"
-    "DOCBOOK_XSL=${docbook_xsl}/share/xml/docbook-xsl-nons/manpages/docbook.xsl"
+    "DOCBOOK_XSL=${docbook-xsl-nons}/share/xml/docbook-xsl-nons/manpages/docbook.xsl"
   ];
 
   # https://github.com/AGWA/git-crypt/issues/232
diff --git a/pkgs/by-name/gi/git-remote-hg/package.nix b/pkgs/by-name/gi/git-remote-hg/package.nix
index 92016ea5b85d..4737127628e0 100644
--- a/pkgs/by-name/gi/git-remote-hg/package.nix
+++ b/pkgs/by-name/gi/git-remote-hg/package.nix
@@ -4,7 +4,7 @@
   python3Packages,
   asciidoc,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   libxslt,
   libxml2,
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [
     asciidoc
     xmlto
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     libxslt
     libxml2
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index eac3068789b6..70b9e383cfe9 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -20,7 +20,7 @@
   texinfo,
   xmlto,
   docbook2x,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   libxslt,
   tcl,
@@ -174,7 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
     texinfo
     xmlto
     docbook2x
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     libxslt
   ]
diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
index 3a5afa1994dc..0740e795fec5 100644
--- a/pkgs/by-name/gn/gnome-session/package.nix
+++ b/pkgs/by-name/gn/gnome-session/package.nix
@@ -15,7 +15,7 @@
   gnome-shell,
   dbus,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   libxslt,
   gettext,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     xmlto
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     dbus # for DTD
     wrapGAppsNoGuiHook
diff --git a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
index 6ab46d33b8bd..166d620c7cf4 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
@@ -31,7 +31,7 @@
   networkmanager,
   gnome-desktop,
   geocode-glib_2,
-  docbook_xsl,
+  docbook-xsl-nons,
   wrapGAppsHook3,
   python3,
   tzdata,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libxml2
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     wrapGAppsHook3
     python3
     udevCheckHook
diff --git a/pkgs/by-name/gp/gpsbabel/package.nix b/pkgs/by-name/gp/gpsbabel/package.nix
index ededbc422855..78f618fc04f9 100644
--- a/pkgs/by-name/gp/gpsbabel/package.nix
+++ b/pkgs/by-name/gp/gpsbabel/package.nix
@@ -11,7 +11,7 @@
   withGUI ? false,
   withDoc ? false,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   expat,
   fop,
   libxml2,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withDoc [
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     expat
     fop
     libxml2
diff --git a/pkgs/by-name/gp/gpscorrelate/package.nix b/pkgs/by-name/gp/gpscorrelate/package.nix
index c158caf7b332..6df07a684ac7 100644
--- a/pkgs/by-name/gp/gpscorrelate/package.nix
+++ b/pkgs/by-name/gp/gpscorrelate/package.nix
@@ -7,7 +7,7 @@
   libxml2,
   gtk3,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_42,
   desktop-file-utils,
   wrapGAppsHook3,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     desktop-file-utils
     docbook_xml_dtd_42
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
     pkg-config
     wrapGAppsHook3
diff --git a/pkgs/by-name/gr/graphene/package.nix b/pkgs/by-name/gr/graphene/package.nix
index 07630f16235f..c390856697c4 100644
--- a/pkgs/by-name/gr/graphene/package.nix
+++ b/pkgs/by-name/gr/graphene/package.nix
@@ -19,7 +19,7 @@
     )
     && !stdenv.hostPlatform.isStatic,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   buildPackages,
   gobject-introspection,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withDocumentation [
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     gtk-doc
   ]
   ++ lib.optionals (withDocumentation && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
diff --git a/pkgs/by-name/gu/gucharmap/package.nix b/pkgs/by-name/gu/gucharmap/package.nix
index 776c955c358d..41ac82af1a05 100644
--- a/pkgs/by-name/gu/gucharmap/package.nix
+++ b/pkgs/by-name/gu/gucharmap/package.nix
@@ -17,7 +17,7 @@
   itstool,
   libxml2,
   yelp-tools,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   gsettings-desktop-schemas,
   unzip,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     intltool
     itstool
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     yelp-tools
     libxml2
diff --git a/pkgs/by-name/gu/guilt/package.nix b/pkgs/by-name/gu/guilt/package.nix
index d3c0688368fd..937593dcbba4 100644
--- a/pkgs/by-name/gu/guilt/package.nix
+++ b/pkgs/by-name/gu/guilt/package.nix
@@ -1,7 +1,7 @@
 {
   asciidoc,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchFromGitHub,
   gawk,
   git,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     asciidoc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     makeWrapper
     perl
     xmlto
diff --git a/pkgs/by-name/gu/gupnp-igd/package.nix b/pkgs/by-name/gu/gupnp-igd/package.nix
index 3ba55f2e462d..14c62950cfd2 100644
--- a/pkgs/by-name/gu/gupnp-igd/package.nix
+++ b/pkgs/by-name/gu/gupnp-igd/package.nix
@@ -8,7 +8,7 @@
   gettext,
   gobject-introspection,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   glib,
   gupnp_1_6,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     gobject-introspection
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_412
   ];
 
diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index 0597d71c68ce..e628262fb8c0 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -21,7 +21,7 @@
   libxml2,
   libsoup_3,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_42,
   samba,
   libmtp,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     wrapGAppsHook3
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_42
   ];
 
diff --git a/pkgs/by-name/i3/i3/package.nix b/pkgs/by-name/i3/i3/package.nix
index dab8b208f809..fc0c1e6472fe 100644
--- a/pkgs/by-name/i3/i3/package.nix
+++ b/pkgs/by-name/i3/i3/package.nix
@@ -31,7 +31,7 @@
   asciidoc,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   findXMLCatalogs,
   nixosTests,
   nix-update-script,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     findXMLCatalogs
   ];
 
diff --git a/pkgs/by-name/i3/i3status/package.nix b/pkgs/by-name/i3/i3status/package.nix
index 5d8b0fb26a1c..bfa33c7d6d49 100644
--- a/pkgs/by-name/i3/i3status/package.nix
+++ b/pkgs/by-name/i3/i3status/package.nix
@@ -14,7 +14,7 @@
   asciidoc,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
   ];
   buildInputs = [
     libconfuse
diff --git a/pkgs/by-name/ig/igraph/package.nix b/pkgs/by-name/ig/igraph/package.nix
index 1ea0a0886ad7..8fcc3e742c15 100644
--- a/pkgs/by-name/ig/igraph/package.nix
+++ b/pkgs/by-name/ig/igraph/package.nix
@@ -13,7 +13,7 @@
   libxml2,
   libxslt,
   docbook_xml_dtd_43,
-  docbook_xsl,
+  docbook-xsl-nons,
   llvmPackages,
   pkg-config,
   plfit,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libxslt
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     pkg-config
     python3
     source-highlight
diff --git a/pkgs/by-name/im/ima-evm-utils/package.nix b/pkgs/by-name/im/ima-evm-utils/package.nix
index 0ed8bbd7da3f..0c6400a55b87 100644
--- a/pkgs/by-name/im/ima-evm-utils/package.nix
+++ b/pkgs/by-name/im/ima-evm-utils/package.nix
@@ -9,7 +9,7 @@
   keyutils,
   asciidoc,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     tpm2-tss
   ];
 
-  env.MANPAGE_DOCBOOK_XSL = "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl";
+  env.MANPAGE_DOCBOOK_XSL = "${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl";
 
   meta = {
     description = "Utility to manage digital signatures of the Linux kernel integrity subsystem (IMA/EVM)";
diff --git a/pkgs/by-name/im/imagination/package.nix b/pkgs/by-name/im/imagination/package.nix
index 3f11a82fedb1..169758adf333 100644
--- a/pkgs/by-name/im/imagination/package.nix
+++ b/pkgs/by-name/im/imagination/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
-  docbook_xsl,
+  docbook-xsl-nons,
   ffmpeg-full,
   glib,
   gtk3,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
-    docbook_xsl
+    docbook-xsl-nons
     intltool
     libxslt
     pkg-config
diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index a662367a881d..b67cae39844b 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -4,7 +4,7 @@
   fetchFromSourcehut,
   asciidoc,
   cmocka,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   meson,
   ninja,
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     asciidoc
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
     meson
     ninja
diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index 7a72752dad87..b4deedbf45d4 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -5,7 +5,7 @@
 
   # build time
   bison,
-  docbook_xsl,
+  docbook-xsl-nons,
   docutils,
   flex,
   gtk-doc,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     bison
-    docbook_xsl
+    docbook-xsl-nons
     docutils
     flex
     gtk-doc
diff --git a/pkgs/by-name/ip/ip2unix/package.nix b/pkgs/by-name/ip/ip2unix/package.nix
index 26c779888203..21b411ee5774 100644
--- a/pkgs/by-name/ip/ip2unix/package.nix
+++ b/pkgs/by-name/ip/ip2unix/package.nix
@@ -11,7 +11,7 @@
   asciidoc,
   libxslt,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxml2,
   docbook5,
   mesonEmulatorHook,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     libxslt.bin
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxml2.bin
     docbook5
     python313Packages.pytest
diff --git a/pkgs/by-name/ir/irker/package.nix b/pkgs/by-name/ir/irker/package.nix
index 1b3eb817e982..8147a39eaf40 100644
--- a/pkgs/by-name/ir/irker/package.nix
+++ b/pkgs/by-name/ir/irker/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   xmlto,
   docbook2x,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     pkg-config
     xmlto
     docbook2x
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_412
   ];
 
diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
index 986bce0dd33d..200dc13a9bb8 100644
--- a/pkgs/by-name/ki/kid3/package.nix
+++ b/pkgs/by-name/ki/kid3/package.nix
@@ -3,7 +3,7 @@
   chromaprint,
   cmake,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchurl,
   ffmpeg,
   flac,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     pkg-config
     python3
     qttools
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env = {
-    DOCBOOKDIR = "${docbook_xsl}/xml/xsl/docbook/";
+    DOCBOOKDIR = "${docbook-xsl-nons}/xml/xsl/docbook/";
     LANG = "C.UTF-8";
     NIX_LDFLAGS = "-lm -lpthread";
   };
diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index b94b35873122..197be4cd5e19 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -15,7 +15,7 @@
   zlib,
   pango,
   pkg-config,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_42,
   python3,
   ncurses,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
-    docbook_xsl
+    docbook-xsl-nons
     pkg-config
     libxslt # xsltproc
     docbook_xml_dtd_42
diff --git a/pkgs/by-name/la/lastpass-cli/package.nix b/pkgs/by-name/la/lastpass-cli/package.nix
index 057ec76a9ca6..851702c29d62 100644
--- a/pkgs/by-name/la/lastpass-cli/package.nix
+++ b/pkgs/by-name/la/lastpass-cli/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   asciidoc,
   cmake,
-  docbook_xsl,
+  docbook-xsl-nons,
   pkg-config,
   bash-completion,
   openssl,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     asciidoc
     cmake
-    docbook_xsl
+    docbook-xsl-nons
     pkg-config
   ];
 
diff --git a/pkgs/by-name/ld/ldmtool/package.nix b/pkgs/by-name/ld/ldmtool/package.nix
index 7c0403980982..5820f5bbf33a 100644
--- a/pkgs/by-name/ld/ldmtool/package.nix
+++ b/pkgs/by-name/ld/ldmtool/package.nix
@@ -13,7 +13,7 @@
   json-glib,
   lvm2,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     sed -i docs/reference/ldmtool/Makefile.am \
-      -e 's|-nonet http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl|--nonet ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl|g'
+      -e 's|-nonet http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl|--nonet ${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl|g'
   '';
 
   configureScript = "sh autogen.sh";
diff --git a/pkgs/by-name/li/libaccounts-glib/package.nix b/pkgs/by-name/li/libaccounts-glib/package.nix
index 998f305c801f..0a8f662067f2 100644
--- a/pkgs/by-name/li/libaccounts-glib/package.nix
+++ b/pkgs/by-name/li/libaccounts-glib/package.nix
@@ -16,7 +16,7 @@
   libxslt,
   pkg-config,
   sqlite,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   gobject-introspection,
 }:
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     check
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     glibcLocales
     gobject-introspection
     gtk-doc
diff --git a/pkgs/by-name/li/libblockdev/package.nix b/pkgs/by-name/li/libblockdev/package.nix
index e0c73ed21e7b..1f098f1b1a5c 100644
--- a/pkgs/by-name/li/libblockdev/package.nix
+++ b/pkgs/by-name/li/libblockdev/package.nix
@@ -20,7 +20,7 @@
   nss,
   volume_key,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   gptfdisk,
   libyaml,
   autoconf-archive,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_43
     gobject-introspection
     gtk-doc
diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
index e02bed45e34f..7d81f6a51b78 100644
--- a/pkgs/by-name/li/libbytesize/package.nix
+++ b/pkgs/by-name/li/libbytesize/package.nix
@@ -2,7 +2,7 @@
   lib,
   autoreconfHook,
   docbook_xml_dtd_43,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchFromGitHub,
   gettext,
   gmp,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     gettext
     gtk-doc
     libxslt
diff --git a/pkgs/by-name/li/libchamplain_libsoup3/package.nix b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
index 0f1449b98c9a..b420982a410b 100644
--- a/pkgs/by-name/li/libchamplain_libsoup3/package.nix
+++ b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
@@ -6,7 +6,7 @@
   ninja,
   vala,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   pkg-config,
   glib,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_412
   ];
 
diff --git a/pkgs/by-name/li/libdatovka/package.nix b/pkgs/by-name/li/libdatovka/package.nix
index f7eea898df4a..ca5f3bc87d6f 100644
--- a/pkgs/by-name/li/libdatovka/package.nix
+++ b/pkgs/by-name/li/libdatovka/package.nix
@@ -9,7 +9,7 @@
   libxml2,
   libxslt,
   curl,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
   configureFlags = [
-    "--with-docbook-xsl-stylesheets=${docbook_xsl}/xml/xsl/docbook"
+    "--with-docbook-xsl-stylesheets=${docbook-xsl-nons}/xml/xsl/docbook"
     "--enable-openssl-backend"
   ];
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libxslt
     curl
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   meta = {
diff --git a/pkgs/by-name/li/libdazzle/package.nix b/pkgs/by-name/li/libdazzle/package.nix
index 7fc278a83007..3aba2072dc6c 100644
--- a/pkgs/by-name/li/libdazzle/package.nix
+++ b/pkgs/by-name/li/libdazzle/package.nix
@@ -10,7 +10,7 @@
   gobject-introspection,
   libxml2,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   dbus,
   xvfb-run,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     gobject-introspection
     libxml2
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_43
     dbus
     glib
diff --git a/pkgs/by-name/li/libfsm/package.nix b/pkgs/by-name/li/libfsm/package.nix
index 4ce704c82cea..e7ffa7b72786 100644
--- a/pkgs/by-name/li/libfsm/package.nix
+++ b/pkgs/by-name/li/libfsm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   bmake,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
 }:
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     bmake
-    docbook_xsl
+    docbook-xsl-nons
     libxslt # xsltproc
   ];
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/li/libhandy_0/package.nix b/pkgs/by-name/li/libhandy_0/package.nix
index 519e74e986c3..3d286e2636a0 100644
--- a/pkgs/by-name/li/libhandy_0/package.nix
+++ b/pkgs/by-name/li/libhandy_0/package.nix
@@ -9,7 +9,7 @@
   gobject-introspection,
   vala,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   gtk3,
   gnome-desktop,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     libxml2
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_43
   ];
   buildInputs = [
diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index 63b3fae8a7ec..18e2ef1ed4e1 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Docs building fails:
     # https://github.com/NixOS/nixpkgs/pull/67204
     # previously with https://github.com/NixOS/nixpkgs/pull/61657#issuecomment-495579489
-    # gtk-doc docbook_xsl docbook_xml_dtd_43 # for docs
+    # gtk-doc docbook-xsl-nons docbook_xml_dtd_43 # for docs
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
diff --git a/pkgs/by-name/li/libieee1284/package.nix b/pkgs/by-name/li/libieee1284/package.nix
index c741a1953059..e49f84b18005 100644
--- a/pkgs/by-name/li/libieee1284/package.nix
+++ b/pkgs/by-name/li/libieee1284/package.nix
@@ -8,7 +8,7 @@
   libtool,
   xmlto,
   docbook_xml_dtd_412,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     xmlto
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/li/libinfinity/package.nix b/pkgs/by-name/li/libinfinity/package.nix
index 68e854e50aa1..b33baa36dc82 100644
--- a/pkgs/by-name/li/libinfinity/package.nix
+++ b/pkgs/by-name/li/libinfinity/package.nix
@@ -12,7 +12,7 @@
   gobject-introspection,
   gtk3 ? null,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   avahi ? null,
   libdaemon,
@@ -44,7 +44,7 @@ let
     nativeBuildInputs = [
       pkg-config
       gtk-doc
-      docbook_xsl
+      docbook-xsl-nons
       docbook_xml_dtd_412
       gobject-introspection
     ];
diff --git a/pkgs/by-name/li/libinsane/package.nix b/pkgs/by-name/li/libinsane/package.nix
index 115562cbe843..c11bb9f316c4 100644
--- a/pkgs/by-name/li/libinsane/package.nix
+++ b/pkgs/by-name/li/libinsane/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitLab,
   pkg-config,
   glib,
-  docbook_xsl,
+  docbook-xsl-nons,
   sane-backends,
   gobject-introspection,
   vala,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     doxygen
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     gobject-introspection
     vala
   ];
diff --git a/pkgs/by-name/li/libisds/package.nix b/pkgs/by-name/li/libisds/package.nix
index 1a99cb241907..53b329fab7f2 100644
--- a/pkgs/by-name/li/libisds/package.nix
+++ b/pkgs/by-name/li/libisds/package.nix
@@ -8,7 +8,7 @@
   libxml2,
   libxslt,
   curl,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   configureFlags = [
-    "--with-docbook-xsl-stylesheets=${docbook_xsl}/xml/xsl/docbook"
+    "--with-docbook-xsl-stylesheets=${docbook-xsl-nons}/xml/xsl/docbook"
   ];
 
   buildInputs = [
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libxslt
     curl
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=deprecated-declarations" ];
diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 8a162fcbeb4f..fbfd894259ba 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -13,7 +13,7 @@
   gnutls,
   enableDocumentation ? stdenv.buildPlatform == stdenv.hostPlatform,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   graphviz,
   python3,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableDocumentation [
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_412
     graphviz
     python3
diff --git a/pkgs/by-name/li/libnma/package.nix b/pkgs/by-name/li/libnma/package.nix
index 0280bf6c146c..50cfbd429b9f 100644
--- a/pkgs/by-name/li/libnma/package.nix
+++ b/pkgs/by-name/li/libnma/package.nix
@@ -12,7 +12,7 @@
   gnome,
   isocodes,
   libxml2,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   mobile-broadband-provider-info,
   gobject-introspection,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gobject-introspection
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_43
     libxml2
     vala
diff --git a/pkgs/by-name/li/libosinfo/package.nix b/pkgs/by-name/li/libosinfo/package.nix
index cf1c0bc87d16..2935488d5072 100644
--- a/pkgs/by-name/li/libosinfo/package.nix
+++ b/pkgs/by-name/li/libosinfo/package.nix
@@ -9,7 +9,7 @@
   gettext,
   gobject-introspection,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   glib,
   libsoup_3,
   libxml2,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     gobject-introspection
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     perl # for pod2man
   ];
   buildInputs = [
diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
index 4c516cf49496..564e71a6aac8 100644
--- a/pkgs/by-name/li/libpsl/package.nix
+++ b/pkgs/by-name/li/libpsl/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildPackages,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   gtk-doc,
   meson,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     gtk-doc
     libxslt
     meson
diff --git a/pkgs/by-name/li/libreswan/package.nix b/pkgs/by-name/li/libreswan/package.nix
index 391991920c23..4de278f5e970 100644
--- a/pkgs/by-name/li/libreswan/package.nix
+++ b/pkgs/by-name/li/libreswan/package.nix
@@ -30,7 +30,7 @@
   ldns,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   findXMLCatalogs,
   dns-root-data,
 }:
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     pkg-config
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     findXMLCatalogs
   ];
 
diff --git a/pkgs/by-name/li/libsignon-glib/package.nix b/pkgs/by-name/li/libsignon-glib/package.nix
index 92d0d5e03a29..0f3970084d3e 100644
--- a/pkgs/by-name/li/libsignon-glib/package.nix
+++ b/pkgs/by-name/li/libsignon-glib/package.nix
@@ -9,7 +9,7 @@
   vala,
   python3,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   docbook_xml_dtd_412,
   glib,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     check
     docbook_xml_dtd_412
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     gobject-introspection
     gtk-doc
     meson
diff --git a/pkgs/by-name/li/libtraceevent/package.nix b/pkgs/by-name/li/libtraceevent/package.nix
index 8c113c22cbc4..891c4eadda83 100644
--- a/pkgs/by-name/li/libtraceevent/package.nix
+++ b/pkgs/by-name/li/libtraceevent/package.nix
@@ -6,7 +6,7 @@
   asciidoc,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   meson,
   ninja,
   cunit,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   ninjaFlags = [
diff --git a/pkgs/by-name/li/libtracefs/package.nix b/pkgs/by-name/li/libtracefs/package.nix
index 4019d55811d4..6d4b535a2f43 100644
--- a/pkgs/by-name/li/libtracefs/package.nix
+++ b/pkgs/by-name/li/libtracefs/package.nix
@@ -7,7 +7,7 @@
   asciidoc,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   source-highlight,
   meson,
   flex,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     source-highlight
     flex
     bison
diff --git a/pkgs/by-name/li/libunique3/package.nix b/pkgs/by-name/li/libunique3/package.nix
index e4aef35d3f17..99369ca761ff 100644
--- a/pkgs/by-name/li/libunique3/package.nix
+++ b/pkgs/by-name/li/libunique3/package.nix
@@ -9,7 +9,7 @@
   gobject-introspection,
   gtk-doc,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   libxml2,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     gtk3
     gtk-doc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
     libxml2
   ];
diff --git a/pkgs/by-name/li/libwnck/package.nix b/pkgs/by-name/li/libwnck/package.nix
index 3494600187cb..957d715f7125 100644
--- a/pkgs/by-name/li/libwnck/package.nix
+++ b/pkgs/by-name/li/libwnck/package.nix
@@ -7,7 +7,7 @@
   ninja,
   pkg-config,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   libx11,
   glib,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     gobject-introspection
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_412
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
index f506e8beb53b..722eddde2bdd 100644
--- a/pkgs/by-name/li/libxklavier/package.nix
+++ b/pkgs/by-name/li/libxklavier/package.nix
@@ -13,7 +13,7 @@
   libice,
   xkbcomp,
   libxkbfile,
-  docbook_xsl,
+  docbook-xsl-nons,
   glib,
   isocodes,
   gobject-introspection,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     gtk-doc
-    docbook_xsl
+    docbook-xsl-nons
     gobject-introspection
   ];
 
diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index c52cf94b86de..9c17bb29736c 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -21,7 +21,7 @@
   libselinux,
   w3m-batch,
   findXMLCatalogs,
-  docbook_xsl_ns,
+  docbook-xsl-ns,
   withLogind ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withAudit ?
     lib.meta.availableOn stdenv.hostPlatform audit
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     w3m-batch
     findXMLCatalogs
-    docbook_xsl_ns
+    docbook-xsl-ns
     docbook5
   ];
 
diff --git a/pkgs/by-name/ls/lsyncd/package.nix b/pkgs/by-name/ls/lsyncd/package.nix
index 90c0306b15f9..ec344cf703ef 100644
--- a/pkgs/by-name/ls/lsyncd/package.nix
+++ b/pkgs/by-name/ls/lsyncd/package.nix
@@ -11,7 +11,7 @@
   asciidoc,
   libxml2,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   darwin,
 }:
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     libxml2
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
   ];
 
diff --git a/pkgs/by-name/lx/lxappearance/package.nix b/pkgs/by-name/lx/lxappearance/package.nix
index a1735c56f049..969f0505eb06 100644
--- a/pkgs/by-name/lx/lxappearance/package.nix
+++ b/pkgs/by-name/lx/lxappearance/package.nix
@@ -8,7 +8,7 @@
   libx11,
   gtk3,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   wrapGAppsHook3,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
     autoreconfHook
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/lx/lxrandr/package.nix b/pkgs/by-name/lx/lxrandr/package.nix
index 86b067c4acb4..a9eaea318013 100644
--- a/pkgs/by-name/lx/lxrandr/package.nix
+++ b/pkgs/by-name/lx/lxrandr/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   autoreconfHook,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   libxml2,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     libxml2
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   patches = [ ./respect-xml-catalog-files-var.patch ];
diff --git a/pkgs/by-name/lx/lxsession/package.nix b/pkgs/by-name/lx/lxsession/package.nix
index d82ea1c50f8c..2d1f525c995b 100644
--- a/pkgs/by-name/lx/lxsession/package.nix
+++ b/pkgs/by-name/lx/lxsession/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   docbook_xml_dtd_412,
-  docbook_xsl,
+  docbook-xsl-nons,
   intltool,
   libxml2,
   libxslt,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/lx/lxterminal/package.nix b/pkgs/by-name/lx/lxterminal/package.nix
index e698ad2c501a..5130ae49405b 100644
--- a/pkgs/by-name/lx/lxterminal/package.nix
+++ b/pkgs/by-name/lx/lxterminal/package.nix
@@ -10,7 +10,7 @@
   wrapGAppsHook3,
   libxslt,
   docbook_xml_dtd_412,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxml2,
   findXMLCatalogs,
   nixosTests,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
     libxslt
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
     libxml2
     findXMLCatalogs
   ];
diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
index 49f95225808f..d98aaf0d141f 100644
--- a/pkgs/by-name/mk/mkvtoolnix/package.nix
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -7,7 +7,7 @@
   rake,
   boost,
   cmark,
-  docbook_xsl,
+  docbook-xsl-nons,
   flac,
   fmt,
   gettext,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
-    docbook_xsl
+    docbook-xsl-nons
     gettext
     gtest
     libxslt
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-update-check"
     "--enable-optimization"
     "--with-boost-libdir=${getLib boost}/lib"
-    "--with-docbook-xsl-root=${docbook_xsl}/share/xml/docbook-xsl"
+    "--with-docbook-xsl-root=${docbook-xsl-nons}/share/xml/docbook-xsl"
     "--with-gettext"
     "--with-extra-includes=${getDev utf8cpp}/include/utf8cpp"
     "--with-extra-libs=${getLib utf8cpp}/lib"
diff --git a/pkgs/by-name/mo/moreutils/package.nix b/pkgs/by-name/mo/moreutils/package.nix
index 9164f648091c..5a9ac9445299 100644
--- a/pkgs/by-name/mo/moreutils/package.nix
+++ b/pkgs/by-name/mo/moreutils/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
   libxml2,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_44,
   makeWrapper,
   parallel, # for its priority
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     libxml2
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_44
   ];
   buildInputs = [
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "CC=${lib.getExe stdenv.cc}"
-    "DOCBOOKXSL=${docbook_xsl}/xml/xsl/docbook"
+    "DOCBOOKXSL=${docbook-xsl-nons}/xml/xsl/docbook"
     "INSTALL_BIN=install"
     "PREFIX=${placeholder "out"}"
   ];
diff --git a/pkgs/by-name/mo/morse-linux/package.nix b/pkgs/by-name/mo/morse-linux/package.nix
index 3f61d49a63da..03c74421240e 100644
--- a/pkgs/by-name/mo/morse-linux/package.nix
+++ b/pkgs/by-name/mo/morse-linux/package.nix
@@ -6,7 +6,7 @@
   pulseaudio,
   pkg-config,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     xmlto
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/mo/mosquitto/package.nix b/pkgs/by-name/mo/mosquitto/package.nix
index f2d1b16612f3..42dda1cda8b3 100644
--- a/pkgs/by-name/mo/mosquitto/package.nix
+++ b/pkgs/by-name/mo/mosquitto/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   c-ares,
   cjson,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     for f in html manpage ; do
       substituteInPlace man/$f.xsl \
-        --replace http://docbook.sourceforge.net/release/xsl/current ${docbook_xsl}/share/xml/docbook-xsl
+        --replace http://docbook.sourceforge.net/release/xsl/current ${docbook-xsl-nons}/share/xml/docbook-xsl
     done
   '';
 
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
   ];
 
diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
index 5ec643742391..8ea8c43047cf 100644
--- a/pkgs/by-name/ne/neomutt/package.nix
+++ b/pkgs/by-name/ne/neomutt/package.nix
@@ -20,7 +20,7 @@
   lua5_2_compat,
   lmdb,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_42,
   w3m,
   mailcap,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withNotmuch notmuch;
 
   nativeBuildInputs = [
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_42
     gettext
     libxml2
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     for f in doc/*.{xml,xsl}*  ; do
       substituteInPlace $f \
-        --replace http://docbook.sourceforge.net/release/xsl/current     ${docbook_xsl}/share/xml/docbook-xsl \
+        --replace http://docbook.sourceforge.net/release/xsl/current     ${docbook-xsl-nons}/share/xml/docbook-xsl \
         --replace http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd ${docbook_xml_dtd_42}/xml/dtd/docbook/docbookx.dtd
     done
 
diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index 2d778e0efd5d..142dd3c0298e 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -60,7 +60,7 @@
   docbook_xml_dtd_412,
   docbook_xml_dtd_42,
   docbook_xml_dtd_43,
-  docbook_xsl,
+  docbook-xsl-nons,
   gtk-doc,
   libxslt,
   python3,
@@ -194,7 +194,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Docs
     gtk-doc
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_412
     docbook_xml_dtd_42
     docbook_xml_dtd_43
diff --git a/pkgs/by-name/nf/nftables/package.nix b/pkgs/by-name/nf/nftables/package.nix
index 6ba71a0b4b8b..9a92c30ad7be 100644
--- a/pkgs/by-name/nf/nftables/package.nix
+++ b/pkgs/by-name/nf/nftables/package.nix
@@ -9,7 +9,7 @@
   libxslt,
   findXMLCatalogs,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libmnl,
   libnftnl,
   libpcap,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     flex
     asciidoc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     findXMLCatalogs
     libxslt
   ]
diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index 39a2ada4da2a..7e36c424aac8 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   asciidoc,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   installShellFiles,
   libxslt,
   python3,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals buildDocs [
     asciidoc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxslt.bin
   ];
 
diff --git a/pkgs/by-name/ni/nix-prefetch/package.nix b/pkgs/by-name/ni/nix-prefetch/package.nix
index fc3096692aa1..f5e8ba01711a 100644
--- a/pkgs/by-name/ni/nix-prefetch/package.nix
+++ b/pkgs/by-name/ni/nix-prefetch/package.nix
@@ -7,7 +7,7 @@
   # nativeBuildInputs
   asciidoc,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   installShellFiles,
   libxml2,
   libxslt,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     asciidoc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     installShellFiles
     libxml2
     libxslt
diff --git a/pkgs/by-name/of/offlineimap/package.nix b/pkgs/by-name/of/offlineimap/package.nix
index 8b4cb8634bf3..c9d0d068f2b2 100644
--- a/pkgs/by-name/of/offlineimap/package.nix
+++ b/pkgs/by-name/of/offlineimap/package.nix
@@ -4,7 +4,7 @@
   python3,
   asciidoc,
   cacert,
-  docbook_xsl,
+  docbook-xsl-nons,
   installShellFiles,
   libxml2,
   libxslt,
@@ -36,7 +36,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [
     asciidoc
-    docbook_xsl
+    docbook-xsl-nons
     installShellFiles
     libxml2
     libxslt
diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index ce828f782f1e..83c324a0ffd9 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -12,7 +12,7 @@
   perl,
   libkrb5,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   libtool_2,
   nixosTests,
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
     "--localstatedir=/var"
     "--disable-kernel-module"
     "--disable-fuse-client"
-    "--with-docbook-stylesheets=${docbook_xsl}/share/xml/docbook-xsl"
+    "--with-docbook-stylesheets=${docbook-xsl-nons}/share/xml/docbook-xsl"
   ]
   ++ lib.optional withTsm "--enable-tivoli-tsm"
   ++ lib.optional (!withNcurses) "--disable-gtx";
diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
index 5abc31d88d1f..638930ebbd30 100644
--- a/pkgs/by-name/op/opensc/package.nix
+++ b/pkgs/by-name/op/opensc/package.nix
@@ -12,7 +12,7 @@
   pcsclite,
   libassuan,
   libxt,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   docbook_xml_dtd_412,
   nix-update-script,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-doc"
     "--localstatedir=/var"
     "--sysconfdir=/etc"
-    "--with-xsl-stylesheetsdir=${docbook_xsl}/xml/xsl/docbook"
+    "--with-xsl-stylesheetsdir=${docbook-xsl-nons}/xml/xsl/docbook"
   ]
   ++
     lib.optional (!stdenv.hostPlatform.isDarwin)
diff --git a/pkgs/by-name/op/opensp/package.nix b/pkgs/by-name/op/opensp/package.nix
index ee7566c553f0..69cdde259a78 100644
--- a/pkgs/by-name/op/opensp/package.nix
+++ b/pkgs/by-name/op/opensp/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   xmlto,
   docbook_xml_dtd_412,
-  docbook_xsl,
+  docbook-xsl-nons,
   autoconf,
   autoconf269,
   automake,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     xmlto
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
   ]
   # Clang 16 fails to build due to inappropriate definitions in the `config.h` generated by the
   # existing configure scripts. Regenerate them to make sure they detect its features correctly.
diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
index ff6d8fc48a7b..623acaf141d2 100644
--- a/pkgs/by-name/pa/pacemaker/package.nix
+++ b/pkgs/by-name/pa/pacemaker/package.nix
@@ -7,7 +7,7 @@
   bzip2,
   corosync,
   dbus,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchFromGitHub,
   getopt,
   gettext,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = lib.optionalString withManpages ''
     # Avoid the use of xmlcatalog to resolve stylesheet for manpages, but set the path directly
     substituteInPlace configure.ac \
-      --replace-fail 'MANPAGE_XSLT=""' 'MANPAGE_XSLT="${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"' \
+      --replace-fail 'MANPAGE_XSLT=""' 'MANPAGE_XSLT="${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl"' \
       --replace-fail 'AS_IF([test x"''${XSLTPROC}" != x""],' 'AS_IF([false],'
   '';
 
diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index 1d1202ef95e0..c2ffbfb1f681 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libtool,
   libxslt,
   pkg-config,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libtool
     libxslt
     pkg-config
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace docs/Makefile.am \
       --replace-fail 'http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl' \
-                     '${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl'
+                     '${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl'
     substituteInPlace docs/*.xml \
       --replace-fail 'http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd' \
                      '${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd'
diff --git a/pkgs/by-name/pa/pastebinit/package.nix b/pkgs/by-name/pa/pastebinit/package.nix
index 75c908817b33..a18c6a68bdb6 100644
--- a/pkgs/by-name/pa/pastebinit/package.nix
+++ b/pkgs/by-name/pa/pastebinit/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   python3,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   installShellFiles,
   callPackage,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
-    xsltproc --nonet ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl pastebinit.xml
+    xsltproc --nonet ${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl pastebinit.xml
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/pa/pax-utils/package.nix b/pkgs/by-name/pa/pax-utils/package.nix
index 2934a4c85a40..5e0aa4d979c1 100644
--- a/pkgs/by-name/pa/pax-utils/package.nix
+++ b/pkgs/by-name/pa/pax-utils/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
   buildPackages,
   docbook_xml_dtd_44,
-  docbook_xsl,
+  docbook-xsl-nons,
   withFuzzing ? stdenv.hostPlatform.isLinux,
   withLibcap ? stdenv.hostPlatform.isLinux,
   withSeccomp ? stdenv.hostPlatform.isLinux,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     docbook_xml_dtd_44
-    docbook_xsl
+    docbook-xsl-nons
     meson
     ninja
     pkg-config
diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 9901ea38116d..b9c107527d2d 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -10,7 +10,7 @@
   asciidoc,
   xmlto,
   makeWrapper,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   libxslt,
   flex,
@@ -103,7 +103,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     asciidoc
     xmlto
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     libxslt
     flex
diff --git a/pkgs/by-name/pg/pg_checksums/package.nix b/pkgs/by-name/pg/pg_checksums/package.nix
index 12cfcb8c824b..4ec998d9915f 100644
--- a/pkgs/by-name/pg/pg_checksums/package.nix
+++ b/pkgs/by-name/pg/pg_checksums/package.nix
@@ -3,7 +3,7 @@
   clangStdenv,
   fetchFromGitHub,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   postgresql,
 }:
 
@@ -32,7 +32,7 @@ clangStdenv.mkDerivation rec {
 
   preConfigure = ''
     substituteInPlace doc/stylesheet-man.xsl \
-      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
+      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl"
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 35241c5c283f..7f055aae9c54 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -2,7 +2,7 @@
   asciidoctor,
   dbus,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchFromGitHub,
   lib,
   libconfig,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     asciidoctor
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     makeWrapper
     meson
     ninja
diff --git a/pkgs/by-name/pi/pixz/package.nix b/pkgs/by-name/pi/pixz/package.nix
index bdd3c10e4bd1..38dc2f277fee 100644
--- a/pkgs/by-name/pi/pixz/package.nix
+++ b/pkgs/by-name/pi/pixz/package.nix
@@ -10,7 +10,7 @@
   libxslt,
   libxml2,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libarchive,
   xz,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     libxml2
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libarchive
     xz
   ];
diff --git a/pkgs/by-name/pl/playerctl/package.nix b/pkgs/by-name/pl/playerctl/package.nix
index 65386de8f42b..61c62253e007 100644
--- a/pkgs/by-name/pl/playerctl/package.nix
+++ b/pkgs/by-name/pl/playerctl/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPackages,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchFromGitHub,
   glib,
   gobject-introspection,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    docbook_xsl
+    docbook-xsl-nons
     gobject-introspection
     gtk-doc
     meson
diff --git a/pkgs/by-name/qd/qdmr/package.nix b/pkgs/by-name/qd/qdmr/package.nix
index 851bda8c8b00..c4d100937dbb 100644
--- a/pkgs/by-name/qd/qdmr/package.nix
+++ b/pkgs/by-name/qd/qdmr/package.nix
@@ -5,7 +5,7 @@
   installShellFiles,
   cmake,
   libxslt,
-  docbook_xsl_ns,
+  docbook-xsl-ns,
   kdePackages,
   libusb1,
   librsvg,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     ''
       substituteInPlace ${file} \
-        --replace ${path}/manpages/docbook\.xsl ${docbook_xsl_ns}/xml/xsl/docbook/manpages/docbook.xsl
+        --replace ${path}/manpages/docbook\.xsl ${docbook-xsl-ns}/xml/xsl/docbook/manpages/docbook.xsl
     '';
 
   cmakeFlags = [
diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 1a4cb4670049..522101ade377 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -7,7 +7,7 @@
   glib-networking,
   asciidoc,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   desktopToDarwinBundle,
   libxml2,
   libxslt,
@@ -64,7 +64,7 @@ python3.pkgs.buildPythonApplication {
     qt6Packages.wrapQtAppsHook
     asciidoc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxml2
     libxslt
   ]
diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index 5d6b9e6a09a4..684d2ab82d7e 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -9,7 +9,7 @@
   git,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   zip,
   unzip,
   rsync,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     unzip
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     zip
     rsync
     python3
diff --git a/pkgs/by-name/ro/roxterm/package.nix b/pkgs/by-name/ro/roxterm/package.nix
index 58dde8671a18..e14332694c3c 100644
--- a/pkgs/by-name/ro/roxterm/package.nix
+++ b/pkgs/by-name/ro/roxterm/package.nix
@@ -3,7 +3,7 @@
   cmake,
   dbus,
   dbus-glib,
-  docbook_xsl,
+  docbook-xsl-nons,
   fetchFromGitHub,
   glib,
   gtk3,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     at-spi2-core
     dbus
     dbus-glib
-    docbook_xsl
+    docbook-xsl-nons
     glib
     gtk3
     harfbuzz
diff --git a/pkgs/by-name/rp/rpm-ostree/package.nix b/pkgs/by-name/rp/rpm-ostree/package.nix
index daed8b5d9b1c..6dbd8b9446eb 100644
--- a/pkgs/by-name/rp/rpm-ostree/package.nix
+++ b/pkgs/by-name/rp/rpm-ostree/package.nix
@@ -15,7 +15,7 @@
   gtk-doc,
   libxml2,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_42,
   docbook_xml_dtd_43,
   gperf,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-doc
     libxml2
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_42
     docbook_xml_dtd_43
   ];
diff --git a/pkgs/by-name/sa/saldl/package.nix b/pkgs/by-name/sa/saldl/package.nix
index aaf90382b3f8..8e894295ff97 100644
--- a/pkgs/by-name/sa/saldl/package.nix
+++ b/pkgs/by-name/sa/saldl/package.nix
@@ -7,7 +7,7 @@
   python3,
   asciidoc,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxml2,
   libxslt,
   curl,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     asciidoc
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxml2
     libxslt
   ];
diff --git a/pkgs/by-name/se/secilc/package.nix b/pkgs/by-name/se/secilc/package.nix
index 1333d978fc07..49da0bfbcf1d 100644
--- a/pkgs/by-name/se/secilc/package.nix
+++ b/pkgs/by-name/se/secilc/package.nix
@@ -5,7 +5,7 @@
   libsepol,
   xmlto,
   docbook_xml_dtd_42,
-  docbook_xsl,
+  docbook-xsl-nons,
   findXMLCatalogs,
   checkpolicy,
 }:
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     xmlto
     docbook_xml_dtd_42
-    docbook_xsl
+    docbook-xsl-nons
     findXMLCatalogs
   ];
 
diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index a8fba8b7e63a..9e96095d66ea 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -7,7 +7,7 @@
   bison,
   flex,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   itstool,
   libxml2,
   libxslt,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     flex
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     itstool
     libxml2
     libxslt
diff --git a/pkgs/by-name/sh/shadowsocks-libev/package.nix b/pkgs/by-name/sh/shadowsocks-libev/package.nix
index 32e950930093..f21a58416ebe 100644
--- a/pkgs/by-name/sh/shadowsocks-libev/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-libev/package.nix
@@ -12,7 +12,7 @@
   asciidoc,
   xmlto,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   nixosTests,
   nix-update-script,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     asciidoc
     xmlto
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
   ];
 
diff --git a/pkgs/by-name/sn/snapper/package.nix b/pkgs/by-name/sn/snapper/package.nix
index f42c9ec928d6..72ae7dcc996a 100644
--- a/pkgs/by-name/sn/snapper/package.nix
+++ b/pkgs/by-name/sn/snapper/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   docbook_xml_dtd_45,
   acl,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    docbook_xsl
+    docbook-xsl-nons
     libxslt
     docbook_xml_dtd_45
     makeWrapper
diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 2946772f76cf..4c1a9b8ca983 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -50,7 +50,7 @@
   perlPackages,
   jansson,
   jose,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   testers,
   versionCheckHook,
@@ -60,7 +60,7 @@
 }:
 
 let
-  docbookFiles = "${docbook_xsl}/share/xml/docbook-xsl/catalog.xml:${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
+  docbookFiles = "${docbook-xsl-nons}/share/xml/docbook-xsl/catalog.xml:${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
   # NOTE: freeipa and sssd need to be built with the same version of python
   inherit (perlPackages) Po4a;
 in
diff --git a/pkgs/by-name/st/stgit/package.nix b/pkgs/by-name/st/stgit/package.nix
index 1199bed8099c..11dd052057aa 100644
--- a/pkgs/by-name/st/stgit/package.nix
+++ b/pkgs/by-name/st/stgit/package.nix
@@ -7,7 +7,7 @@
   installShellFiles,
   makeWrapper,
   asciidoc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   xmlto,
   curl,
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
     asciidoc
     xmlto
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     perl
   ];
@@ -55,9 +55,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     for f in Documentation/*.xsl; do
       substituteInPlace $f \
         --replace http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl \
-                  ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl \
+                  ${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl \
         --replace http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl \
-                  ${docbook_xsl}/xml/xsl/docbook/html/docbook.xsl
+                  ${docbook-xsl-nons}/xml/xsl/docbook/html/docbook.xsl
     done
 
     substituteInPlace Documentation/texi.xsl \
diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 07171b20101f..de6b9c1a4df2 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -26,7 +26,7 @@
   libuuid,
   libivykis,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   pcre2,
   mongoc,
   rabbitmq-c,
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--enable-manpages"
-    "--with-docbook=${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
+    "--with-docbook=${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl"
     "--enable-dynamic-linking"
     "--enable-systemd"
     "--enable-smtp"
diff --git a/pkgs/by-name/sy/system-config-printer/package.nix b/pkgs/by-name/sy/system-config-printer/package.nix
index a88673504faf..126438f5def0 100644
--- a/pkgs/by-name/sy/system-config-printer/package.nix
+++ b/pkgs/by-name/sy/system-config-printer/package.nix
@@ -8,7 +8,7 @@
   xmlto,
   wrapGAppsHook3,
   docbook_xml_dtd_412,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxml2,
   desktop-file-utils,
   libusb1,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     xmlto
     libxml2
     docbook_xml_dtd_412
-    docbook_xsl
+    docbook-xsl-nons
     desktop-file-utils
     python3Packages.wrapPython
     python3Packages.build
diff --git a/pkgs/by-name/sy/systemd-bootchart/package.nix b/pkgs/by-name/sy/systemd-bootchart/package.nix
index 8bd68bd30052..4e3c22520a9e 100644
--- a/pkgs/by-name/sy/systemd-bootchart/package.nix
+++ b/pkgs/by-name/sy/systemd-bootchart/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   systemdLibs,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
 }:
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
   ];
 
diff --git a/pkgs/by-name/tg/tgt/package.nix b/pkgs/by-name/tg/tgt/package.nix
index 4dda633a3e39..75b5a5c60623 100644
--- a/pkgs/by-name/tg/tgt/package.nix
+++ b/pkgs/by-name/tg/tgt/package.nix
@@ -6,7 +6,7 @@
   libaio,
   systemdLibs,
   perl,
-  docbook_xsl,
+  docbook-xsl-nons,
   coreutils,
   lsof,
   makeWrapper,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     makeWrapper
   ];
 
diff --git a/pkgs/by-name/th/thunar-unwrapped/package.nix b/pkgs/by-name/th/thunar-unwrapped/package.nix
index cd6c949ee461..2becb584b51e 100644
--- a/pkgs/by-name/th/thunar-unwrapped/package.nix
+++ b/pkgs/by-name/th/thunar-unwrapped/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   bashNonInteractive,
-  docbook_xsl,
+  docbook-xsl-nons,
   gettext,
   xfce4-exo,
   gdk-pixbuf,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   nativeBuildInputs = [
-    docbook_xsl
+    docbook-xsl-nons
     gettext
     libxslt
     pkg-config
diff --git a/pkgs/by-name/ti/tig/package.nix b/pkgs/by-name/ti/tig/package.nix
index 0142d364f284..d1f3406575c4 100644
--- a/pkgs/by-name/ti/tig/package.nix
+++ b/pkgs/by-name/ti/tig/package.nix
@@ -5,7 +5,7 @@
   ncurses,
   asciidoc,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   readline,
   makeWrapper,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     asciidoc
     xmlto
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     findXMLCatalogs
     pkg-config
diff --git a/pkgs/by-name/tr/trace-cmd/package.nix b/pkgs/by-name/tr/trace-cmd/package.nix
index 75afc2cb6486..4f25b5076811 100644
--- a/pkgs/by-name/tr/trace-cmd/package.nix
+++ b/pkgs/by-name/tr/trace-cmd/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   asciidoc,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   libxslt,
   libtraceevent,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     pkg-config
     xmlto
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     source-highlight
   ];
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     "devman"
   ];
 
-  env.MANPAGE_DOCBOOK_XSL = "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl";
+  env.MANPAGE_DOCBOOK_XSL = "${docbook-xsl-nons}/xml/xsl/docbook/manpages/docbook.xsl";
 
   dontConfigure = true;
 
diff --git a/pkgs/by-name/ud/udisks/package.nix b/pkgs/by-name/ud/udisks/package.nix
index e62fee1b6f25..9753d3f1dece 100644
--- a/pkgs/by-name/ud/udisks/package.nix
+++ b/pkgs/by-name/ud/udisks/package.nix
@@ -17,7 +17,7 @@
   which,
   expat,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   util-linux,
   mdadm,
   libgudev,
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     docbook_xml_dtd_412
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     udevCheckHook
   ];
 
diff --git a/pkgs/by-name/un/unclutter-xfixes/package.nix b/pkgs/by-name/un/unclutter-xfixes/package.nix
index 7d8940ef8154..a604ef29afff 100644
--- a/pkgs/by-name/un/unclutter-xfixes/package.nix
+++ b/pkgs/by-name/un/unclutter-xfixes/package.nix
@@ -10,7 +10,7 @@
   pkg-config,
   asciidoc,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
 
   unstableGitUpdater,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
     pkg-config
     asciidoc
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
   ];
   buildInputs = [
     libev
diff --git a/pkgs/by-name/us/usbguard/package.nix b/pkgs/by-name/us/usbguard/package.nix
index 1c064adadb46..593a4aea9bd3 100644
--- a/pkgs/by-name/us/usbguard/package.nix
+++ b/pkgs/by-name/us/usbguard/package.nix
@@ -10,7 +10,7 @@
   libxslt,
   libxml2,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   dbus-glib,
   libcap_ng,
   libqb,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt # xsltproc
     libxml2 # xmllint
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     dbus-glib # gdbus-codegen
     protobuf # protoc
   ];
diff --git a/pkgs/by-name/vi/viking/package.nix b/pkgs/by-name/vi/viking/package.nix
index fc726f7b40ae..d74e7f83bb83 100644
--- a/pkgs/by-name/vi/viking/package.nix
+++ b/pkgs/by-name/vi/viking/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   desktopToDarwinBundle,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   intltool,
   itstool,
   libxslt,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     intltool
     itstool
     libxslt
diff --git a/pkgs/by-name/vi/virtualbox/package.nix b/pkgs/by-name/vi/virtualbox/package.nix
index 7c434d5d0fc6..63b3c37fce56 100644
--- a/pkgs/by-name/vi/virtualbox/package.nix
+++ b/pkgs/by-name/vi/virtualbox/package.nix
@@ -29,7 +29,7 @@
   qt6,
   pkg-config,
   which,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   alsa-lib,
   curl,
@@ -131,7 +131,7 @@ stdenv_32bit.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     which
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_43
     yasm
     glslang
diff --git a/pkgs/by-name/wa/wayland/package.nix b/pkgs/by-name/wa/wayland/package.nix
index 46a705218881..eb5088a7a96d 100644
--- a/pkgs/by-name/wa/wayland/package.nix
+++ b/pkgs/by-name/wa/wayland/package.nix
@@ -16,7 +16,7 @@
   libxslt,
   xmlto,
   python3,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_45,
   docbook_xml_dtd_42,
   testers,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     mdbook
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
   ];
 
   buildInputs = [
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     epoll-shim
   ]
   ++ lib.optionals withDocumentation [
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     docbook_xml_dtd_42
   ];
diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
index 855144f5ace2..7f232d6d81dd 100644
--- a/pkgs/by-name/xd/xdg-user-dirs/package.nix
+++ b/pkgs/by-name/xd/xdg-user-dirs/package.nix
@@ -5,7 +5,7 @@
   ninja,
   fetchurl,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_43,
   gettext,
   makeBinaryWrapper,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     makeBinaryWrapper
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_43
     gettext
   ];
diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 5ae39fe59c3b..57ed27be5d76 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -11,7 +11,7 @@
   libxslt,
   docbook_xml_dtd_412,
   docbook_xml_dtd_43,
-  docbook_xsl,
+  docbook-xsl-nons,
   xmlto,
   # runtime deps
   resholve,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     docbook_xml_dtd_412
     docbook_xml_dtd_43
-    docbook_xsl
+    docbook-xsl-nons
     xmlto
   ];
 
diff --git a/pkgs/by-name/xf/xfburn/package.nix b/pkgs/by-name/xf/xfburn/package.nix
index 75e0fb873755..c549e2114644 100644
--- a/pkgs/by-name/xf/xfburn/package.nix
+++ b/pkgs/by-name/xf/xfburn/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  docbook_xsl,
+  docbook-xsl-nons,
   glib,
   libxslt,
   meson,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    docbook_xsl
+    docbook-xsl-nons
     glib # glib-genmarshal
     libxslt # xsltproc
     meson
diff --git a/pkgs/by-name/xf/xfce4-dev-tools/package.nix b/pkgs/by-name/xf/xfce4-dev-tools/package.nix
index a83d2cbe2f3a..33051646d453 100644
--- a/pkgs/by-name/xf/xfce4-dev-tools/package.nix
+++ b/pkgs/by-name/xf/xfce4-dev-tools/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   autoreconfHook,
   bashNonInteractive,
-  docbook_xsl,
+  docbook-xsl-nons,
   libxslt,
   meson,
   pkg-config,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
-    docbook_xsl
+    docbook-xsl-nons
     libxslt # for xsltproc
     # x-d-t itself is not a meson project, but the xfce-do-release script wants
     # `meson rewrite kwargs`, thus this is checked by `AC_CHECK_PROGS`.
diff --git a/pkgs/by-name/xf/xfce4-exo/package.nix b/pkgs/by-name/xf/xfce4-exo/package.nix
index 569ef2b02e54..4c2bf4ed812d 100644
--- a/pkgs/by-name/xf/xfce4-exo/package.nix
+++ b/pkgs/by-name/xf/xfce4-exo/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  docbook_xsl,
+  docbook-xsl-nons,
   gettext,
   pkg-config,
   xfce4-dev-tools,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     gettext
     perl
     pkg-config
diff --git a/pkgs/by-name/xf/xfce4-terminal/package.nix b/pkgs/by-name/xf/xfce4-terminal/package.nix
index 9315d0a7aeb3..f1421f678a75 100644
--- a/pkgs/by-name/xf/xfce4-terminal/package.nix
+++ b/pkgs/by-name/xf/xfce4-terminal/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   glib,
   libxslt, # xsltproc
   meson,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     glib # glib-mkenums
     libxslt # xsltproc
     meson
diff --git a/pkgs/by-name/xm/xmlto/package.nix b/pkgs/by-name/xm/xmlto/package.nix
index 7e49fd56836b..05d6f89f3d22 100644
--- a/pkgs/by-name/xm/xmlto/package.nix
+++ b/pkgs/by-name/xm/xmlto/package.nix
@@ -3,7 +3,6 @@
   bash,
   coreutils,
   docbook_xml_dtd_45,
-  docbook_xsl,
   docbook-xsl-nons,
   fetchgit,
   findutils,
diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index eed399b1786e..6ad17bafe267 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  docbook_xsl,
+  docbook-xsl-nons,
   exempi,
   gdk-pixbuf,
   glib,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    docbook_xsl
+    docbook-xsl-nons
     gobject-introspection
     gtk-doc
     itstool
diff --git a/pkgs/by-name/yu/yubico-pam/package.nix b/pkgs/by-name/yu/yubico-pam/package.nix
index 9dc1897ce5fb..9c6e8102d866 100644
--- a/pkgs/by-name/yu/yubico-pam/package.nix
+++ b/pkgs/by-name/yu/yubico-pam/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   asciidoc,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   pam,
   yubikey-personalization,
   libyubikey,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     asciidoc
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
   ];
   buildInputs = [
     pam
diff --git a/pkgs/by-name/zb/zbar/package.nix b/pkgs/by-name/zb/zbar/package.nix
index cd879801723c..5caf978bf8b7 100644
--- a/pkgs/by-name/zb/zbar/package.nix
+++ b/pkgs/by-name/zb/zbar/package.nix
@@ -12,7 +12,7 @@
   wrapGAppsHook3,
   gtk3,
   xmlto,
-  docbook_xsl,
+  docbook-xsl-nons,
   autoreconfHook,
   dbus,
   enableVideo ? stdenv.hostPlatform.isLinux,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     pkg-config
     xmlto
     autoreconfHook
-    docbook_xsl
+    docbook-xsl-nons
   ]
   ++ lib.optionals enableVideo [
     wrapGAppsHook3
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 18e059342d6c..5787ddabe4ad 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -378,7 +378,7 @@ builtins.intersectAttrs super {
       pkgs.buildPackages.libxslt
     ];
     postBuild = ''
-      xsl=${pkgs.buildPackages.docbook_xsl}/share/xml/docbook-xsl
+      xsl=${pkgs.buildPackages.docbook-xsl-nons}/share/xml/docbook-xsl
       make -C doc man XSLTPROC_MAN_STYLESHEET=$xsl/manpages/profile-docbook.xsl
     '';
     postInstall = ''
diff --git a/pkgs/development/libraries/drumstick/default.nix b/pkgs/development/libraries/drumstick/default.nix
index c8a6fbbc1fef..b7db1b9133cb 100644
--- a/pkgs/development/libraries/drumstick/default.nix
+++ b/pkgs/development/libraries/drumstick/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   cmake,
   docbook_xml_dtd_45,
-  docbook_xsl,
+  docbook-xsl-nons,
   doxygen,
   graphviz-nox,
   pkg-config,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     cmake
     docbook_xml_dtd_45
     docbook_xml_dtd_45
-    docbook_xsl
+    docbook-xsl-nons
     doxygen
     graphviz-nox
     pkg-config
diff --git a/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix b/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
index fd708d7d735a..804120826078 100644
--- a/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kdoctools/default.nix
@@ -6,7 +6,7 @@
   cmake,
   extra-cmake-modules,
   docbook_xml_dtd_45,
-  docbook_xsl_ns,
+  docbook-xsl-ns,
   karchive,
   ki18n,
   qtbase,
@@ -51,7 +51,7 @@ mkDerivation {
   ];
   cmakeFlags = [
     "-DDocBookXML4_DTD_DIR=${docbook_xml_dtd_45}/xml/dtd/docbook"
-    "-DDocBookXSL_DIR=${docbook_xsl_ns}/xml/xsl/docbook"
+    "-DDocBookXSL_DIR=${docbook-xsl-ns}/xml/xsl/docbook"
   ];
   postFixup = ''
     moveToOutput "share/doc" "$dev"
diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index 79315098aea6..7e00d595561c 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -2,8 +2,8 @@
   stdenv,
   lib,
   fetchurl,
-  docbook_xsl,
-  docbook_xsl_ns,
+  docbook-xsl-nons,
+  docbook-xsl-ns,
   gettext,
   libxml2,
   libxslt,
@@ -60,8 +60,8 @@ buildPerlPackage rec {
       gettext
       libxml2
       libxslt
-      docbook_xsl
-      docbook_xsl_ns
+      docbook-xsl-nons
+      docbook-xsl-ns
       ModuleBuild
       docbook_xml_dtd_45
       docbook_sgml_dtd_41
diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
index 898782104398..6c87849edec4 100644
--- a/pkgs/os-specific/linux/iputils/default.nix
+++ b/pkgs/os-specific/linux/iputils/default.nix
@@ -7,7 +7,7 @@
   pkg-config,
   gettext,
   libxslt,
-  docbook_xsl_ns,
+  docbook-xsl-ns,
   libcap,
   libidn2,
   iproute2,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gettext
     libxslt.bin
-    docbook_xsl_ns
+    docbook-xsl-ns
   ];
   buildInputs = [ libcap ] ++ lib.optional (!stdenv.hostPlatform.isMusl) libidn2;
   nativeCheckInputs = [ iproute2 ];
diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
index 169d5a3ce996..d46aa135e5ef 100644
--- a/pkgs/os-specific/linux/kmod/default.nix
+++ b/pkgs/os-specific/linux/kmod/default.nix
@@ -7,7 +7,7 @@
   automake,
   docbook_xml_dtd_42,
   docbook_xml_dtd_43,
-  docbook_xsl,
+  docbook-xsl-nons,
   gtk-doc,
   libtool,
   pkg-config,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoconf
     automake
-    docbook_xsl
+    docbook-xsl-nons
     libtool
     libxslt
     pkg-config
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 769f3fc14135..e42f89ad8e95 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -181,7 +181,7 @@
   pname ? "systemd",
 
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_42,
   docbook_xml_dtd_45,
   withLogTrace ? false,
@@ -319,7 +319,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withMan [
     libxslt
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_42
     docbook_xml_dtd_45
   ]
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 87ac125f6c5e..3e5d6e41ba59 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -10,7 +10,7 @@
   flex,
   perl,
   libxslt,
-  docbook_xsl,
+  docbook-xsl-nons,
   fixDarwinDylibNames,
   docbook_xml_dtd_45,
   readline,
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl.pkgs.JSON
     libxslt
     libtasn1 # Needed also natively for `asn1Parser` program
-    docbook_xsl
+    docbook-xsl-nons
     docbook_xml_dtd_45
     cmocka
     rpcsvc-proto
diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
index cf25e8d5ed1c..287ba298d9a0 100644
--- a/pkgs/tools/package-management/packagekit/default.nix
+++ b/pkgs/tools/package-management/packagekit/default.nix
@@ -11,7 +11,7 @@
   gobject-introspection,
   vala,
   jansson,
-  docbook_xsl_ns,
+  docbook-xsl-ns,
   gtk-doc,
   boost,
   meson,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace data/meson.build \
       --replace-fail "install_dir: join_paths(get_option('localstatedir'), 'lib', 'PackageKit')," "install_dir: join_paths('$out', 'var', 'lib', 'PackageKit'),"
     substituteInPlace client/meson.build \
-      --replace-fail http://docbook.sourceforge.net/release/xsl-ns/current ${docbook_xsl_ns}/share/xml/docbook-xsl-ns
+      --replace-fail http://docbook.sourceforge.net/release/xsl-ns/current ${docbook-xsl-ns}/share/xml/docbook-xsl-ns
 
     # Fix /usr/bin/env python3 not being available.
     patchShebangs tests/runner/setup-test-root.py
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 69f6328ad368..746ede7f01ad 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -783,6 +783,8 @@ mapAliases {
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
   dnslink-std-go = throw "'dnslink-std-go' has been removed as it is broken, unmaintained, and upstream archived the project in July 2026"; # Added 2026-09-18
   dnsmon-go = throw "'dnsmon-go' has been removed because upstream archived the project in August 2025."; # Added 2026-09-02
+  docbook_xsl = docbook-xsl-nons; # Added 2026-12-20
+  docbook_xsl_ns = docbook-xsl-ns; # Added 2026-12-20
   docker-distribution = throw "'docker-distribution' has been renamed to/replaced by 'distribution'"; # Converted to throw 2025-10-27
   docker-machine-hyperkit = throw "docker-machine-hyperkit has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   docker-sync = throw "'docker-sync' has been removed because it was broken and unmaintained"; # Added 2025-08-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82362873bd6..67e9052e0927 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7351,10 +7351,6 @@ with pkgs;
     docbook-xsl-ns
     ;
 
-  # TODO: move this to aliases
-  docbook_xsl = docbook-xsl-nons;
-  docbook_xsl_ns = docbook-xsl-ns;
-
   documentation-highlighter = callPackage ../misc/documentation-highlighter { };
 
   moeli = eduli;
