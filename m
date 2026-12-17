From: "Wim Lewis" <wiml@hhhh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: 3.26.6 -> 3.26.10
Date: Thu, 17 Dec 2026 04:54:40 +0000
Message-ID: <603510.patch.bdb293a32ece@nixpkgs.nixlore.dev>
In-Reply-To: <603510@nixpkgs.nixlore.dev>
References: <603510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603510/commits/bdb293a32ece215b161f30f5679e628592222195
X-GitHub-Login: wiml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hplip/gcc-compatability.patch | 14 ------------
 pkgs/by-name/hp/hplip/package.nix             | 22 +++++++++----------
 .../hp/hplip/remove-imageprocessor.patch      | 10 ++++-----
 3 files changed, 14 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/hp/hplip/gcc-compatability.patch

diff --git a/pkgs/by-name/hp/hplip/gcc-compatability.patch b/pkgs/by-name/hp/hplip/gcc-compatability.patch
deleted file mode 100644
index 65abfa6328eb..000000000000
--- a/pkgs/by-name/hp/hplip/gcc-compatability.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/scan/sane/ledmi.h b/scan/sane/ledmi.h
-index a987c5d..f72847b 100644
---- a/scan/sane/ledmi.h
-+++ b/scan/sane/ledmi.h
-@@ -162,7 +162,7 @@ struct ledm_session
- int bb_open(struct ledm_session*);
- int bb_close(struct ledm_session*);
- int bb_get_parameters(struct ledm_session*, SANE_Parameters*, int);
--int bb_is_paper_in_adf();         /* 0 = no paper in adf, 1 = paper in adf, -1 = error */
-+int bb_is_paper_in_adf(struct ledm_session*);         /* 0 = no paper in adf, 1 = paper in adf, -1 = error */
- SANE_Status bb_start_scan(struct ledm_session*);
- int bb_get_image_data(struct ledm_session*, int); 
- int bb_end_page(struct ledm_session*, int);
-
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index a1ba05bc6115..83bd651339b9 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -36,21 +36,21 @@
 let
 
   pname = "hplip";
-  version = "3.26.6";
+  version = "3.26.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/hplip/hplip-${version}.tar.gz";
-    hash = "sha256-X7IjWpy27AfLR4bEBmsVE1nDATJNVKqr9prn7vNWBrM=";
+    hash = "sha256-Vd3yTiLTBQu7/ZX/15fCD4PW6WK7QBV7PgejXZ5e7EU=";
   };
 
   plugin = fetchurl {
-    url = "https://developers.hp.com/sites/default/files/2026-09/hplip-${version}-plugin.run";
+    url = "https://developers.hp.com/sites/default/files/2026-12/hplip-${version}-plugin.run";
     # HTTP 403 otherwise
     curlOptsList = [
       "--user-agent"
       "Mozilla/5.0 Gecko/20100101 Firefox/150.0"
     ];
-    hash = "sha256-u4MHEr+sxFZ+hxRSLxNZp0nfNEeGJWyFE+3t8+lFUyU=";
+    hash = "sha256-fVR4q4rP0iXKGtGohS2/S7lUIvGjAlI4dsvvxpzK93Q=";
   };
 
   hplipState = replaceVars ./hplip.state {
@@ -156,8 +156,6 @@ python3Packages.buildPythonApplication {
     # don't on NixOS).  Add the equivalent NixOS path, /var/lib/cups/path/share.
     # See: https://github.com/NixOS/nixpkgs/issues/21796
     ./hplip-3.20.11-nixos-cups-ppd-search-path.patch
-    # https://bugs.launchpad.net/hplip/+bug/2096650
-    ./gcc-compatability.patch
 
     # Remove all ImageProcessor functionality since that is closed source
     ./remove-imageprocessor.patch
@@ -238,7 +236,7 @@ python3Packages.buildPythonApplication {
   postConfigure = ''
     # don't save timestamp, in order to improve reproducibility
     substituteInPlace Makefile \
-      --replace "GZIP_ENV = --best" "GZIP_ENV = --best -n"
+      --replace-warn "GZIP_ENV = --best" "GZIP_ENV = --best -n"
   '';
 
   enableParallelBuilding = true;
@@ -338,15 +336,15 @@ python3Packages.buildPythonApplication {
     done
   '';
   postFixup = ''
-    substituteInPlace $out/etc/hp/hplip.conf --replace /usr $out
+    substituteInPlace $out/etc/hp/hplip.conf --replace-fail /usr $out
     # Patch udev rules:
     # with plugin, they upload firmware to printers,
     # without plugin, they complain about the missing plugin.
     substituteInPlace $out/etc/udev/rules.d/56-hpmud.rules \
-      --replace {,${bash}}/bin/sh \
-      --replace /usr/bin/nohup "" \
-      --replace {,${util-linux}/bin/}logger \
-      --replace {/usr,$out}/bin
+      --replace-warn {,${bash}}/bin/sh \
+      --replace-warn /usr/bin/nohup "" \
+      --replace-fail {,${util-linux}/bin/}logger \
+      --replace-fail {/usr,$out}/bin
     remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/lib/*.so)
   '';
 
diff --git a/pkgs/by-name/hp/hplip/remove-imageprocessor.patch b/pkgs/by-name/hp/hplip/remove-imageprocessor.patch
index 7ef43dfa3928..93a80db3477f 100644
--- a/pkgs/by-name/hp/hplip/remove-imageprocessor.patch
+++ b/pkgs/by-name/hp/hplip/remove-imageprocessor.patch
@@ -1,8 +1,6 @@
-diff --git a/Makefile.am b/Makefile.am
-index ccd4eff..4bdf027 100644
 --- a/Makefile.am
 +++ b/Makefile.am
-@@ -179,7 +179,7 @@ if !HPLIP_CLASS_DRIVER
+@@ -185,7 +185,7 @@
  dist_hplip_SCRIPTS = hpssd.py __init__.py hpdio.py
  endif #HPLIP_CLASS_DRIVER
  
@@ -10,8 +8,8 @@ index ccd4eff..4bdf027 100644
 +dist_noinst_DATA += prnt/drv/hpijs.drv.in.template prnt/drv/hpcups.drv.in.template
  
  dist_noinst_DATA += prnt/ipp-usb/HPLIP.conf
- dist_noinst_SCRIPTS += dat2drv.py install.py  hplip-install init-suse-firewall init-iptables-firewall class_rpm_build.sh hplipclassdriver.spec createPPD.sh Makefile_dat2drv hpijs-drv
-@@ -605,7 +605,7 @@ hpcups_SOURCES = prnt/hpcups/HPCupsFilter.cpp prnt/hpcups/HPCupsFilter.h prnt/hp
+ dist_noinst_SCRIPTS += dat2drv.py install.py  hplip-install init-suse-firewall init-iptables-firewall init-ufw-firewall close-ufw-firewall class_rpm_build.sh hplipclassdriver.spec createPPD.sh Makefile_dat2drv hpijs-drv
+@@ -611,7 +611,7 @@
  hpcups_CPPFLAGS = -I$(srcdir)/prnt/hpcups -I$(srcdir)/prnt -I$(srcdir)/common -D_GNU_SOURCE
  hpcups_CXXFLAGS = $(APDK_ENDIAN_FLAG) $(DBUS_CFLAGS) $(AM_CXXFLAGS)
  hpcups_LDFLAGS = $(AM_LDFLAGS)
@@ -20,7 +18,7 @@ index ccd4eff..4bdf027 100644
  #else
  #hpcupsdir = $(cupsfilterdir)
  #hpcups_PROGRAMS = hpcups
-@@ -707,20 +707,6 @@ endif #HPLIP_CLASS_DRIVER
+@@ -713,20 +713,6 @@
  
  install-data-hook:
  if HPLIP_BUILD
