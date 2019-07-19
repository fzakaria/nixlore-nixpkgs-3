From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] moving files for building default.nix don't have to traverse all unrelated source dirs - docs to doc.nix - ccpd.service to Misc
Date: Fri, 19 Jul 2019 10:12:24 +0000
Message-ID: <65069.patch.c17bef56af57@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/c17bef56af57eaa95113d792abdaf22ffc9688d0
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Misc/ccpd.service | 13 +++++++++++++
 ccpd.service      | 13 -------------
 default.nix       | 38 +++++++++++++-------------------------
 doc.nix           | 34 ++++++++++++++++++++++++++++++++++
 4 files changed, 60 insertions(+), 38 deletions(-)
 create mode 100644 Misc/ccpd.service
 delete mode 100644 ccpd.service
 create mode 100644 doc.nix

diff --git a/Misc/ccpd.service b/Misc/ccpd.service
new file mode 100644
index 000000000000..387bc9fed583
--- /dev/null
+++ b/Misc/ccpd.service
@@ -0,0 +1,13 @@
+# original : https://aur.archlinux.org/cgit/aur.git/plain/ccpd.service?h=capt-src
+
+[Unit]
+Description=Canon CAPT daemon
+Requires=org.cups.cupsd.service
+After=org.cups.cupsd.service
+
+[Service]
+Type=forking
+ExecStart=/usr/bin/ccpd
+
+[Install]
+WantedBy=printer.target
diff --git a/ccpd.service b/ccpd.service
deleted file mode 100644
index 387bc9fed583..000000000000
--- a/ccpd.service
+++ /dev/null
@@ -1,13 +0,0 @@
-# original : https://aur.archlinux.org/cgit/aur.git/plain/ccpd.service?h=capt-src
-
-[Unit]
-Description=Canon CAPT daemon
-Requires=org.cups.cupsd.service
-After=org.cups.cupsd.service
-
-[Service]
-Type=forking
-ExecStart=/usr/bin/ccpd
-
-[Install]
-WantedBy=printer.target
diff --git a/default.nix b/default.nix
index 3ee841cdcd4d..b960bd895dee 100644
--- a/default.nix
+++ b/default.nix
@@ -4,18 +4,18 @@ with nixpkgs;
 let
   common = callPackage ./common.nix {};
   capt = callPackage ./capt.nix { cndrvcups-common = common;};
+  doc = callPackage ./doc.nix {};
 in
-  # capt
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
   pname = "capt-driverpack";
   version = "0.1";
 
-  src = ./.;
+  src = ./Misc;
 
   buildInputs = [
-    common capt
+    common capt doc
     tree
   ];
 
@@ -30,17 +30,12 @@ stdenv.mkDerivation rec {
     ##NOTE: list output of `common` and `capt` for debugging
     tree ${common} > $out/common_build.log
     tree ${capt} > $out/capt_build.log
+    tree ${doc} > $out/doc_build.log
 
-    ##NOTE: include other external files outside the source section below,
-
-    # Custom License
-    install -dm755 $out/share/licenses
-    install -Dm664 Doc/LICENSE-EN.txt $out/share/licenses/LICENSE-EN.txt
-
-    # Guide & README
-    install -Dm664 Doc/guide-capt-2.7xUK.tar.gz $out/share/doc/capt-src/guide-capt-2.7xUK.tar.gz
-    install -Dm664 Doc/README-capt-2.71UK.txt $out/share/doc/capt-src/README-capt-2.71UK.txt
-    install -dm755 $out/share/ppd/cupsfilters
+    ##TODO: check how Nix's systemd works and edit `ccpd.service`
+    # Installation of the custom Arch Linux CCPD systemd service
+    install -dm755 $out/lib/systemd/system/
+    install -Dm664 ccpd.service $out/lib/systemd/system/ccpd.service
 
     ###################################################################
     ##FIXME: the problematic code collected here to be able to cache `capt.nix` build
@@ -49,19 +44,12 @@ stdenv.mkDerivation rec {
     ##FIXME: stuck with invalid group `lp`
     # install -dm750 -o root -g lp $out/var/captmon/
 
-    ##TODO: check how Nix's systemd works and edit `ccpd.service`
-
-    # Installation of the custom Arch Linux CCPD systemd service
-    install -dm755 $out/lib/systemd/system/
-    install -Dm664 ccpd.service $out/lib/systemd/system/ccpd.service
-
     ##FIXME: how to install a ppd to cups?
-    # pushd $out/share/cups/model
-    #   for fn in CN*CAPT*.ppd; do
-    #       ln -s /share/cups/model/$fn $out/share/ppd/cupsfilters/$fn
-    #   done
-    # popd
-
+    ##       capt's ppd files are in ${capt}/share/cups/model
+    install -dm755 $out/share/ppd/cupsfilters/
+    for _f in ${capt}/share/cups/model/CN*CAPT*.ppd; do
+      ln -s $_f $out/share/ppd/cupsfilters
+    done
   '';
 }
 
diff --git a/doc.nix b/doc.nix
new file mode 100644
index 000000000000..68e7d4e75c56
--- /dev/null
+++ b/doc.nix
@@ -0,0 +1,34 @@
+{
+  stdenv
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "cndrvcups-doc";
+  version = "2.71";
+
+  src = ./Doc;
+
+  # install directions based on arch PKGBUILD file
+  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
+
+  installPhase = ''
+    mkdir -p $out
+
+    # Custom License
+    install -dm755 $out/share/licenses
+    install -Dm664 LICENSE-EN.txt $out/share/licenses/LICENSE-EN.txt
+
+    # Guide & README
+    install -Dm664 guide-capt-2.7xUK.tar.gz $out/share/doc/capt-src/guide-capt-2.7xUK.tar.gz
+    install -Dm664 README-capt-2.71UK.txt $out/share/doc/capt-src/README-capt-2.71UK.txt
+    install -dm755 $out/share/ppd/cupsfilters
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Canon CAPT driver";
+    longDescription = ''
+      Canon CAPT driver
+    '';
+  };
+}
