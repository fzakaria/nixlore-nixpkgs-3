From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsurf: init at 3.5
Date: Sun, 19 Jun 2016 03:34:59 +0000
Message-ID: <16326.patch.c141385ef9d8@nixpkgs.nixlore.dev>
In-Reply-To: <16326@nixpkgs.nixlore.dev>
References: <16326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16326/commits/c141385ef9d8b2bca11ac59edfe90b70a9500b63
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/netsurf/default.nix | 63 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 ++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/applications/misc/netsurf/default.nix

diff --git a/pkgs/applications/misc/netsurf/default.nix b/pkgs/applications/misc/netsurf/default.nix
new file mode 100644
index 000000000000..221e4c05e365
--- /dev/null
+++ b/pkgs/applications/misc/netsurf/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchurl, SDL, perl, curl, libpng, libjpeg, fetchgit, pkgconfig
+, expat, gperf, bison, flex, openssl, perlPackages, coreutils, which
+, libidn, spidermonkey_185, gtk2, makeWrapper, check, nspr, nettools
+, libxml2, ui }:
+
+stdenv.mkDerivation rec {
+
+  name = "netsurf-${version}";
+  version = "3.5";
+
+  src = fetchgit {
+    url = "http://git.netsurf-browser.org/netsurf-all.git";
+    rev = "06c2a483a718573d3db65ae7b107772915c753bc";
+    sha256 = "15hal3lj3lrs71aranl6rmp9xq45dv3mn3mwqk682xs7kf521f3h";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ SDL perl curl libpng pkgconfig expat gperf bison flex
+    openssl libjpeg perlPackages.HTMLParser coreutils which libidn gtk2
+    makeWrapper check nspr nettools libxml2 ];
+
+  preConfigure = ''
+    export PKG_CONFIG_PATH=$out/lib/pkgconfig:$PKG_CONFIG_PATH
+    ( echo NETSURF_USE_DUKTAPE := NO;
+      echo override NETSURF_GTK_RESOURCES := $out/share/res;
+    # Disable experimental Javascript.
+      echo override NETSURF_USE_MOZJS := NO )> netsurf/Makefile.config
+  '';
+
+  buildPhase = ''
+    # ui can be any of : gtk framebuffer.
+    # framebuffer can use sdl, but is buggy currently.
+    export TARGET=${ui}
+    export PREFIX=$out
+    export PATH=$out/bin:$PATH
+    for i in buildsystem \
+      nsgenbind \
+      libnsfb libwapcaplet libparserutils libcss libhubbub libdom \
+      libnsbmp libnsgif librosprite libnsutils libutf8proc
+    do
+      (cd $i && make install )
+    done
+    # the actual browser
+    (cd netsurf && make)
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share
+    case "${ui}" in
+      framebuffer) cp netsurf/nsfb $out/bin/netsurf ;;
+      gtk) cp netsurf/nsgtk $out/bin/netsurf ;;
+    esac
+    cp -r netsurf/$TARGET/res $out/share
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.netsurf-browser.org/";
+    description = "Free opensource web browser";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.vrthra ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63df5b3cce83..1a41ae275383 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2207,6 +2207,10 @@ in
 
   netdata = callPackage ../tools/system/netdata { };
 
+  netsurf = callPackage ../applications/misc/netsurf {
+    ui = "gtk";
+  };
+
   netperf = callPackage ../applications/networking/netperf { };
 
   netsniff-ng = callPackage ../tools/networking/netsniff-ng { };
