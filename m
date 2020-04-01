From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xrdp: 0.9.9 -> 0.9.12, refactor
Date: Wed, 01 Apr 2020 05:50:55 +0000
Message-ID: <83928.patch.ec84b41924bc@nixpkgs.nixlore.dev>
In-Reply-To: <83928@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928/commits/ec84b41924bc8157696e110783f5568a8ba801f5
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- xrdp: 0.9.9 -> 0.9.12
- xrdp: enable additional configure options
- xorgxrdp: split into separate package
- xorgxrdp: 0.2.9 -> 0.2.12
---
 .../networking/remote/xrdp/default.nix        | 194 +++++++++---------
 .../networking/remote/xrdp/xorgxrdp.nix       |  40 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 134 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/applications/networking/remote/xrdp/xorgxrdp.nix

diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index 5d33f186df7b..0cfb71b45d15 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -1,105 +1,95 @@
-{ stdenv, fetchFromGitHub, pkgconfig, which, perl, autoconf, automake, libtool, openssl, systemd, pam, fuse, libjpeg, libopus, nasm, xorg }:
-
-let
-  xorgxrdp = stdenv.mkDerivation rec {
-    pname = "xorgxrdp";
-    version = "0.2.9";
-
-    src = fetchFromGitHub {
-      owner = "neutrinolabs";
-      repo = "xorgxrdp";
-      rev = "v${version}";
-      sha256 = "1bhp5x47hajhinvglmc4vxxnpjvfjm6369njb3ghqfr7c5xypvzr";
-    };
-
-    nativeBuildInputs = [ pkgconfig autoconf automake which libtool nasm ];
-
-    buildInputs = [ xorg.xorgserver ];
-
-    postPatch = ''
-      # patch from Debian, allows to run xrdp daemon under unprivileged user
-      substituteInPlace module/rdpClientCon.c \
-        --replace 'g_sck_listen(dev->listen_sck);' 'g_sck_listen(dev->listen_sck); g_chmod_hex(dev->uds_data, 0x0660);'
-
-      substituteInPlace configure.ac \
-        --replace 'moduledir=`pkg-config xorg-server --variable=moduledir`' "moduledir=$out/lib/xorg/modules" \
-        --replace 'sysconfdir="/etc"' "sysconfdir=$out/etc"
-    '';
-
-    preConfigure = "./bootstrap";
-
-    configureFlags = [ "XRDP_CFLAGS=-I${xrdp.src}/common"  ];
-
-    enableParallelBuilding = true;
+{ stdenv, fetchFromGitHub, fetchpatch
+, pkgconfig, which, autoconf, automake, libtool, nasm, perl
+, openssl, systemd, pam, fuse, libjpeg, libopus, pixman, xorg, xorgxrdp }:
+
+stdenv.mkDerivation rec {
+  version = "0.9.12";
+  pname = "xrdp";
+
+  src = fetchFromGitHub {
+    owner = "neutrinolabs";
+    repo = "xrdp";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "155yixhhq64gyacjhd5llvhxc1ys4smkhlk5573vc9n1h4f49nix";
   };
 
-  xrdp = stdenv.mkDerivation rec {
-    version = "0.9.9";
-    pname = "xrdp";
-
-    src = fetchFromGitHub {
-      owner = "volth";
-      repo = "xrdp";
-      rev = "refs/tags/runtime-cfg-path-${version}";  # Fixes https://github.com/neutrinolabs/xrdp/issues/609; not a patch on top of the official repo because "xorgxrdp.configureFlags" above includes "xrdp.src" which must be patched already
-      fetchSubmodules = true;
-      sha256 = "0ynj6pml4f38y8571ryhifza57wfqg4frdrjcwzw3fmryiznfm1z";
-    };
-
-    nativeBuildInputs = [ pkgconfig autoconf automake which libtool nasm ];
-
-    buildInputs = [ openssl systemd pam fuse libjpeg libopus xorg.libX11 xorg.libXfixes xorg.libXrandr ];
-
-    postPatch = ''
-      substituteInPlace sesman/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
-    '';
-
-    preConfigure = ''
-      (cd librfxcodec && ./bootstrap && ./configure --prefix=$out --enable-static --disable-shared)
-      ./bootstrap
-    '';
-    dontDisableStatic = true;
-    configureFlags = [ "--with-systemdsystemunitdir=/var/empty" "--enable-ipv6" "--enable-jpeg" "--enable-fuse" "--enable-rfxcodec" "--enable-opus" ];
-
-    installFlags = [ "DESTDIR=$(out)" "prefix=" ];
-
-    postInstall = ''
-      # remove generated keys (as non-determenistic) and upstart script
-      rm $out/etc/xrdp/{rsakeys.ini,key.pem,cert.pem,xrdp.sh}
-
-      cp $src/keygen/openssl.conf $out/share/xrdp/openssl.conf
-
-      substituteInPlace $out/etc/xrdp/sesman.ini --replace /etc/xrdp/pulse $out/etc/xrdp/pulse
-
-      # remove all session types except Xorg (they are not supported by this setup)
-      ${perl}/bin/perl -i -ne 'print unless /\[(X11rdp|Xvnc|console|vnc-any|sesman-any|rdp-any|neutrinordp-any)\]/ .. /^$/' $out/etc/xrdp/xrdp.ini
-
-      # remove all session types and then add Xorg
-      ${perl}/bin/perl -i -ne 'print unless /\[(X11rdp|Xvnc|Xorg)\]/ .. /^$/' $out/etc/xrdp/sesman.ini
-
-      cat >> $out/etc/xrdp/sesman.ini <<EOF
-
-      [Xorg]
-      param=${xorg.xorgserver}/bin/Xorg
-      param=-modulepath
-      param=${xorgxrdp}/lib/xorg/modules,${xorg.xorgserver}/lib/xorg/modules
-      param=-config
-      param=${xorgxrdp}/etc/X11/xrdp/xorg.conf
-      param=-noreset
-      param=-nolisten
-      param=tcp
-      param=-logfile
-      param=.xorgxrdp.%s.log
-      EOF
-    '';
-
-    enableParallelBuilding = true;
-
-    meta = with stdenv.lib; {
-      description = "An open source RDP server";
-      homepage = https://github.com/neutrinolabs/xrdp;
-      license = licenses.asl20;
-      maintainers = [ maintainers.volth ];
-      platforms = platforms.linux;
-    };
+  patches = [
+    # patch to allow to specify runtime config
+    (fetchpatch {
+      url = "https://github.com/xtruder/xrdp/commit/fd437b3500d763bb1a9958aefa9506fa363530ea.patch";
+      sha256 = "1xijqpvp7mzzwcja2mz0nmb5n344zgmx3knnigkfd96y60xf4rj4";
+    })
+  ];
+
+  nativeBuildInputs = [ pkgconfig autoconf automake which libtool nasm perl ];
+
+  buildInputs = with xorg; [
+    openssl systemd pam fuse
+    libjpeg libopus
+    libX11 libXfixes libXrandr pixman
+  ];
+
+  postPatch = ''
+    substituteInPlace sesman/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
+  '';
+
+  preConfigure = ''
+    (cd librfxcodec && ./bootstrap && ./configure --prefix=$out --enable-static --disable-shared)
+    ./bootstrap
+  '';
+  dontDisableStatic = true;
+  configureFlags = [
+    "--with-systemdsystemunitdir=/var/empty"
+    "--enable-ipv6"
+    "--enable-jpeg"
+    "--enable-fuse"
+    "--enable-rfxcodec"
+    "--enable-pixman"
+    "--enable-painter"
+    "--enable-vsock"
+    "--enable-opus"
+  ];
+
+  installFlags = [ "DESTDIR=$(out)" "prefix=" ];
+
+  postInstall = ''
+    # remove generated keys (as non-determenistic) and upstart script
+    rm $out/etc/xrdp/{rsakeys.ini,key.pem,cert.pem}
+
+    cp $src/keygen/openssl.conf $out/share/xrdp/openssl.conf
+
+    substituteInPlace $out/etc/xrdp/sesman.ini --replace /etc/xrdp/pulse $out/etc/xrdp/pulse
+
+    # remove all session types except Xorg (they are not supported by this setup)
+    ${perl}/bin/perl -i -ne 'print unless /\[(X11rdp|Xvnc|console|vnc-any|sesman-any|rdp-any|neutrinordp-any)\]/ .. /^$/' $out/etc/xrdp/xrdp.ini
+
+    # remove all session types and then add Xorg
+    ${perl}/bin/perl -i -ne 'print unless /\[(X11rdp|Xvnc|Xorg)\]/ .. /^$/' $out/etc/xrdp/sesman.ini
+
+    cat >> $out/etc/xrdp/sesman.ini <<EOF
+
+    [Xorg]
+    param=${xorg.xorgserver}/bin/Xorg
+    param=-modulepath
+    param=${xorgxrdp}/lib/xorg/modules,${xorg.xorgserver}/lib/xorg/modules
+    param=-config
+    param=${xorgxrdp}/etc/X11/xrdp/xorg.conf
+    param=-noreset
+    param=-nolisten
+    param=tcp
+    param=-logfile
+    param=.xorgxrdp.%s.log
+    EOF
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "An open source RDP server";
+    homepage = https://github.com/neutrinolabs/xrdp;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ volth offline ];
+    platforms = platforms.linux;
   };
-in xrdp
+}
diff --git a/pkgs/applications/networking/remote/xrdp/xorgxrdp.nix b/pkgs/applications/networking/remote/xrdp/xorgxrdp.nix
new file mode 100644
index 000000000000..3db4abf2d781
--- /dev/null
+++ b/pkgs/applications/networking/remote/xrdp/xorgxrdp.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchFromGitHub, pkgconfig, autoconf, automake, which, libtool, nasm
+, xorg, xrdp }:
+
+stdenv.mkDerivation rec {
+  pname = "xorgxrdp";
+  version = "0.2.12";
+
+  src = fetchFromGitHub {
+    owner = "neutrinolabs";
+    repo = "xorgxrdp";
+    rev = "v${version}";
+    sha256 = "0fi9bhvykdkwirgcgm5fgkvdzfn983rk077cwyn95pij4xp4g7qb";
+  };
+
+  nativeBuildInputs = [ pkgconfig autoconf automake which libtool nasm ];
+  buildInputs = [ xorg.xorgserver ];
+
+  postPatch = ''
+    # patch from Debian, allows to run xrdp daemon under unprivileged user
+    substituteInPlace module/rdpClientCon.c \
+      --replace 'g_sck_listen(dev->listen_sck);' 'g_sck_listen(dev->listen_sck); g_chmod_hex(dev->uds_data, 0x0660);'
+
+    substituteInPlace configure.ac \
+      --replace 'moduledir=`pkg-config xorg-server --variable=moduledir`' "moduledir=$out/lib/xorg/modules" \
+      --replace 'sysconfdir="/etc"' "sysconfdir=$out/etc"
+  '';
+
+  preConfigure = "./bootstrap";
+  configureFlags = [ "XRDP_CFLAGS=-I${xrdp.src}/common"  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Xorg drivers for xrdp";
+    homepage = https://github.com/neutrinolabs/xorgxrdp;
+    license = licenses.mit;
+    maintainers = with maintainers; [ volth offline ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb99a1aa2b40..71d832dcd6ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19706,6 +19706,8 @@ in
 
   xrdp = callPackage ../applications/networking/remote/xrdp { };
 
+  xorgxrdp = callPackage ../applications/networking/remote/xrdp/xorgxrdp.nix { };
+
   freerdp = callPackage ../applications/networking/remote/freerdp {
     inherit libpulseaudio;
     inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good;
