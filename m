From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] kdeApps: update to 14.12.1
Date: Thu, 15 Jan 2015 16:15:55 +0000
Message-ID: <5786.patch.c6f1c754720b@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786/commits/c6f1c754720b271d9625a657e1f519bd6c3dde6a
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-14.12/default.nix  |  114 +-
 .../kde-apps-14.12/dependencies.nix           |   40 +
 .../kde-apps-14.12/dependencies.sh            |    2 +-
 .../kdelibs/polkit-install.patch              |   12 +
 pkgs/applications/kde-apps-14.12/manifest.nix | 1662 +++++++++--------
 pkgs/applications/kde-apps-14.12/manifest.sh  |    2 +-
 pkgs/applications/kde-apps-14.12/renames.nix  |    5 +
 pkgs/build-support/autonix/default.nix        |   10 +-
 pkgs/desktops/plasma-5.1/default.nix          |    2 +-
 .../libraries/kde-frameworks-5.5/default.nix  |    2 +-
 10 files changed, 1007 insertions(+), 844 deletions(-)
 create mode 100644 pkgs/applications/kde-apps-14.12/kdelibs/polkit-install.patch

diff --git a/pkgs/applications/kde-apps-14.12/default.nix b/pkgs/applications/kde-apps-14.12/default.nix
index 7d60f6675fad..fb5a46fbc63e 100644
--- a/pkgs/applications/kde-apps-14.12/default.nix
+++ b/pkgs/applications/kde-apps-14.12/default.nix
@@ -23,9 +23,17 @@ let
   mirror = "mirror://kde";
 
   renames =
-    builtins.removeAttrs
+    (builtins.removeAttrs
       (import ./renames.nix {})
-      ["Backend" "CTest"];
+      ["Backend" "CTest"])
+    // {
+      "KDE4" = "kdelibs";
+      "Kexiv2" = "libkexiv2";
+      "Kdcraw" = "libkdcraw";
+      "Kipi" = "libkipi";
+      "LibKMahjongg" = "libkmahjongg";
+      "LibKonq" = "kde-baseapps";
+    };
 
   scope =
     # packages in this collection
@@ -35,16 +43,28 @@ let
     # packages from nixpkgs
     (with pkgs;
       {
+        ACL = acl;
+        Akonadi = kde4.akonadi;
         Alsa = alsaLib;
+        Automoc4 = automoc4;
+        Avahi = avahi;
+        BISON = bison;
+        Baloo = kde4.baloo;
+        Boost = boost156;
+        Canberra = libcanberra;
         Cdparanoia = cdparanoia;
         CUPS = cups;
+        DBusMenuQt = libdbusmenu_qt;
         DjVuLibre = djvulibre;
+        ENCHANT = enchant;
         EPub = ebook_tools;
         Eigen2 = eigen2;
         Eigen3 = eigen;
         Exiv2 = exiv2;
+        FAM = fam;
         FFmpeg = ffmpeg;
         Flac = flac;
+        FLEX = flex;
         Freetype = freetype;
         GMP = gmp;
         Gettext = gettext;
@@ -53,38 +73,44 @@ let
         Grantlee = grantlee;
         GSL = gsl;
         HUNSPELL = hunspell;
+        HUpnp = herqq;
+        Jasper = jasper;
         KActivities = kde4.kactivities;
-        KDE4 = kde4.kdelibs;
-        KDE4Workspace = kde4.kde_workspace;
-        Kexiv2 = kdeApps.libkexiv2;
-        Kdcraw = kdeApps.libkdcraw;
-        KdepimLibs = kde4.kdepimlibs;
-        Kipi = kdeApps.libkipi;
         LCMS2 = lcms2;
+        Ldap = openldap;
         LibAttica = attica;
         LibGcrypt = libgcrypt;
-        LibKMahjongg = kdeApps.libkmahjongg;
-        LibKonq = kdeApps.kde-baseapps;
         LibSSH = libssh;
         LibSpectre = libspectre;
         LibVNCServer = libvncserver;
+        Libical = libical;
         MusicBrainz3 = libmusicbrainz;
         NetworkManager = networkmanager;
         OggVorbis = libvorbis;
         OpenAL = openal;
         OpenEXR = openexr;
         Poppler = poppler.poppler_qt4;
+        Prison = prison;
         PulseAudio = pulseaudio;
+        PythonLibrary = python;
         Qalculate = libqalculate;
         QCA2 = qca2;
+        QImageBlitz = qimageblitz;
+        QJSON = qjson;
+        Qt4 = qt4;
         Samba = samba;
+        Sasl2 = cyrus_sasl;
+        SharedDesktopOntologies = shared_desktop_ontologies;
         SndFile = libsndfile;
         Speechd = speechd;
         TIFF = libtiff;
         Taglib = taglib;
         TelepathyQt4 = telepathy_qt;
         TunePimp = libtunepimp;
+        UDev = udev;
+        USB = libusb;
         Xscreensaver = xscreensaver;
+        Xsltproc = libxslt;
       }
     );
 
@@ -126,6 +152,57 @@ let
           + " -I${ilmbase}/include/OpenEXR";
       };
 
+      kde-workspace = with pkgs; super.kde-workspace // {
+        buildInputs = with xlibs;
+          super.kde-workspace.buildInputs
+          ++
+          [
+            libxkbfile libXcomposite xcbutilimage xcbutilkeysyms
+            xcbutilrenderutil
+          ];
+        nativeBuildInputs =
+          super.kde-workspace.nativeBuildInputs
+          ++ [ pkgconfig ];
+      };
+
+      kdelibs = with pkgs; super.kdelibs // {
+        buildInputs =
+          super.kdelibs.buildInputs ++ [ attr libxslt polkit_qt4 xz ];
+
+        nativeBuildInputs =
+          super.kdelibs.nativeBuildInputs ++ [ pkgconfig ];
+
+        NIX_CFLAGS_COMPILE = "-I${ilmbase}/include/OpenEXR";
+
+        propagatedBuildInputs =
+          super.kdelibs.propagatedBuildInputs ++ [ qt4 soprano phonon strigi ];
+
+        propagatedNativeBuildInputs =
+          super.kdelibs.propagatedNativeBuildInputs
+          ++ [ automoc4 cmake perl shared_mime_info ];
+
+        patches = [ ./kdelibs/polkit-install.patch ];
+
+        cmakeFlags = [
+          "-DDOCBOOKXML_CURRENTDTD_DIR=${docbook_xml_dtd_42}/xml/dtd/docbook"
+          "-DDOCBOOKXSL_DIR=${docbook_xsl}/xml/xsl/docbook"
+          "-DHUPNP_ENABLED=ON"
+          "-DWITH_SOLID_UDISKS2=ON"
+        ];
+      };
+
+      kdepim = with pkgs; super.kdepim // {
+        buildInputs =
+          super.kdepim.buildInputs ++ [ gpgme libassuan ];
+        nativeBuildInputs =
+          super.kdepim.nativeBuildInputs ++ [ pkgconfig ];
+      };
+
+      kdepimlibs = with pkgs; super.kdepimlibs // {
+        nativeBuildInputs =
+          super.kdepimlibs.nativeBuildInputs ++ [ pkgconfig ];
+      };
+
       kdesdk-thumbnailers = with pkgs; super.kdesdk-thumbnailers // {
         nativeBuildInputs =
           super.kdesdk-thumbnailers.nativeBuildInputs
@@ -138,6 +215,7 @@ let
 
       kmix = with pkgs; super.kmix // {
         nativeBuildInputs = super.kmix.nativeBuildInputs ++ [pkgconfig];
+        cmakeFlags = [ "-DKMIX_KF5_BUILD=ON" ];
       };
 
       kmousetool = with pkgs; super.kmousetool // {
@@ -157,35 +235,31 @@ let
       };
 
       libkdcraw = with pkgs; super.libkdcraw // {
-        buildInputs = super.libkdcraw.buildInputs ++ [kde4.kdelibs libraw];
+        buildInputs = super.libkdcraw.buildInputs ++ [scope.KDE4 libraw];
         nativeBuildInputs = super.libkdcraw.nativeBuildInputs ++ [pkgconfig];
       };
 
       libkexiv2 = with pkgs; super.libkexiv2 // {
-        buildInputs = super.libkexiv2.buildInputs ++ [exiv2 kde4.kdelibs];
+        buildInputs = super.libkexiv2.buildInputs ++ [exiv2 scope.KDE4];
       };
 
       libkface = with pkgs; super.libkface // {
-        buildInputs = super.libkface.buildInputs ++ [kde4.kdelibs opencv];
+        buildInputs = super.libkface.buildInputs ++ [scope.KDE4 opencv];
       };
 
       libkipi = with pkgs; super.libkipi // {
-        buildInputs = super.libkipi.buildInputs ++ [kde4.kdelibs];
+        buildInputs = super.libkipi.buildInputs ++ [scope.KDE4];
       };
 
       libksane = with pkgs; super.libksane // {
-        buildInputs = super.libksane.buildInputs ++ [kde4.kdelibs saneBackends];
-      };
-
-      okular = with pkgs; super.okular // {
-        buildInputs = super.okular.buildInputs ++ [ebook_tools];
+        buildInputs = super.libksane.buildInputs ++ [scope.KDE4 saneBackends];
       };
 
     };
 
   kdeApps = generateCollection ./. {
     inherit (kf5) mkDerivation;
-    inherit mirror preResolve postResolve scope;
+    inherit mirror preResolve postResolve renames scope;
   };
 
 in kdeApps
diff --git a/pkgs/applications/kde-apps-14.12/dependencies.nix b/pkgs/applications/kde-apps-14.12/dependencies.nix
index 45f18bfa50c4..a32fc688828b 100644
--- a/pkgs/applications/kde-apps-14.12/dependencies.nix
+++ b/pkgs/applications/kde-apps-14.12/dependencies.nix
@@ -777,6 +777,14 @@
     propagatedUserEnvPkgs = [  ];
   };
 
+  kde-workspace = {
+    buildInputs = [ "Akonadi" "Boost" "DBusMenuQt" "Fontconfig" "Freetype" "GLIB2" "JPEG" "KActivities" "KDE4" "KDeclarative" "KdepimLibs" "NepomukCore" "OpenGL" "OpenGLES" "PCIUTILS" "PNG" "Prison" "PythonLibrary" "QImageBlitz" "QJSON" "Qalculate" "Qt4" "RAW1394" "Sensors" "Soprano" "Strigi" "UDev" "USB" "Wayland" "X11" "X11_XCB" "XCB" "Xmms" "ZLIB" "libgps" ];
+    nativeBuildInputs = [ "cmake" ];
+    propagatedBuildInputs = [  ];
+    propagatedNativeBuildInputs = [  ];
+    propagatedUserEnvPkgs = [  ];
+  };
+
   kdeartwork = {
     buildInputs = [ "Eigen3" "KDE4" "KDE4Workspace" "Kexiv2" "OpenGL" "Xscreensaver" ];
     nativeBuildInputs = [ "cmake" ];
@@ -817,6 +825,14 @@
     propagatedUserEnvPkgs = [  ];
   };
 
+  kdelibs = {
+    buildInputs = [ "ACL" "AGG" "ASPELL" "Automoc4" "Avahi" "BZip2" "Blitz" "BlueZ" "Carbon" "DBusMenuQt" "DNSSD" "DocBookXML" "DocBookXSL" "ENCHANT" "Eigen2" "FAM" "FFmpeg" "Flac" "Flex" "GIF" "GObject" "GSSAPI" "GStreamer" "Grantlee" "HSPELL" "HUNSPELL" "HUpnp" "IOKit" "JPEG" "Jasper" "KDE4" "KDE4Internal" "LCMS" "LibArt" "LibAttica" "LibXml2" "Libintl" "OpenEXR" "OpenSSL" "PCRE" "PNG" "QCA2" "QImageBlitz" "Qt4" "SharedDesktopOntologies" "SharedMimeInfo" "Soprano" "Sqlite" "Strigi" "UDev" "USB" "Xine" "Xmms" "ZLIB" ];
+    nativeBuildInputs = [ "BISON" "FLEX" "LibXslt" "Perl" "cmake" ];
+    propagatedBuildInputs = [  ];
+    propagatedNativeBuildInputs = [  ];
+    propagatedUserEnvPkgs = [ "SharedMimeInfo" ];
+  };
+
   kdenetwork-filesharing = {
     buildInputs = [ "KDE4" ];
     nativeBuildInputs = [ "cmake" ];
@@ -833,6 +849,30 @@
     propagatedUserEnvPkgs = [  ];
   };
 
+  kdepim = {
+    buildInputs = [ "Akonadi" "Baloo" "Boost" "Git" "Grantlee" "KDE4" "KdepimLibs" "LibKGAPI2" "Prison" "QGpgme" "QJSON" "Sasl2" "Xsltproc" "ZLIB" ];
+    nativeBuildInputs = [ "DBLATEX_EXECUTABLE" "cmake" ];
+    propagatedBuildInputs = [  ];
+    propagatedNativeBuildInputs = [  ];
+    propagatedUserEnvPkgs = [  ];
+  };
+
+  kdepim-runtime = {
+    buildInputs = [ "AccountsQt" "Akonadi" "Boost" "KDE4" "KdepimLibs" "LibKFbAPI" "LibKGAPI2" "Libkolab" "Libkolabxml" "QJSON" "Qt4" "Sasl2" "SharedMimeInfo" "SignOnQt" "Xsltproc" ];
+    nativeBuildInputs = [ "_testrunner" "cmake" ];
+    propagatedBuildInputs = [  ];
+    propagatedNativeBuildInputs = [  ];
+    propagatedUserEnvPkgs = [ "SharedMimeInfo" ];
+  };
+
+  kdepimlibs = {
+    buildInputs = [ "Akonadi" "Boost" "Gpgme" "KDE4" "Ldap" "LibXml2" "Libical" "Prison" "QJSON" "Sasl2" "SharedMimeInfo" "Xsltproc" ];
+    nativeBuildInputs = [ "LibXslt" "PERL_EXECUTABLE" "_testrunner" "cmake" ];
+    propagatedBuildInputs = [  ];
+    propagatedNativeBuildInputs = [  ];
+    propagatedUserEnvPkgs = [ "SharedMimeInfo" ];
+  };
+
   kdesdk-kioslaves = {
     buildInputs = [ "KDE4" "SVN" ];
     nativeBuildInputs = [ "Perl" "cmake" ];
diff --git a/pkgs/applications/kde-apps-14.12/dependencies.sh b/pkgs/applications/kde-apps-14.12/dependencies.sh
index c4b00a70b43f..e00c7770ab8e 100755
--- a/pkgs/applications/kde-apps-14.12/dependencies.sh
+++ b/pkgs/applications/kde-apps-14.12/dependencies.sh
@@ -4,7 +4,7 @@ manifestXML=$(nix-build -E 'with (import ../../.. {}); autonix.writeManifestXML
 
 autonixDepsKf5=""
 if [[ -z $1 ]]; then
-    autonixDepsKF5=$(nix-build ../../.. -A haskellPackages.autonixDepsKf5)/bin
+    autonixDepsKF5=$(nix-build ../../.. -A haskellngPackages.autonix-deps-kf5)/bin
 else
     autonixDepsKF5="$1/dist/build/kf5-deps"
 fi
diff --git a/pkgs/applications/kde-apps-14.12/kdelibs/polkit-install.patch b/pkgs/applications/kde-apps-14.12/kdelibs/polkit-install.patch
new file mode 100644
index 000000000000..d2ecac663ec5
--- /dev/null
+++ b/pkgs/applications/kde-apps-14.12/kdelibs/polkit-install.patch
@@ -0,0 +1,12 @@
+diff -ru -x '*~' kdelibs-4.6.90-orig/kdecore/auth/ConfigureChecks.cmake kdelibs-4.6.90/kdecore/auth/ConfigureChecks.cmake
+--- kdelibs-4.6.90-orig/kdecore/auth/ConfigureChecks.cmake	2011-05-20 22:24:54.000000000 +0200
++++ kdelibs-4.6.90/kdecore/auth/ConfigureChecks.cmake	2011-07-12 14:03:00.000000000 +0200
+@@ -139,7 +139,7 @@
+         ${CMAKE_INSTALL_PREFIX} _KDE4_AUTH_POLICY_FILES_INSTALL_DIR
+         ${POLKITQT-1_POLICY_FILES_INSTALL_DIR})
+ 
+-    set(KDE4_AUTH_POLICY_FILES_INSTALL_DIR ${_KDE4_AUTH_POLICY_FILES_INSTALL_DIR} CACHE STRING 
++    set(KDE4_AUTH_POLICY_FILES_INSTALL_DIR "\${CMAKE_INSTALL_PREFIX}/share/polkit-1/actions" CACHE STRING 
+         "Where policy files generated by KAuth will be installed" FORCE)
+ elseif(KDE4_AUTH_BACKEND_NAME STREQUAL "FAKE")
+     set (KAUTH_COMPILING_FAKE_BACKEND TRUE)
diff --git a/pkgs/applications/kde-apps-14.12/manifest.nix b/pkgs/applications/kde-apps-14.12/manifest.nix
index 7e56526df532..6751af8858ed 100644
--- a/pkgs/applications/kde-apps-14.12/manifest.nix
+++ b/pkgs/applications/kde-apps-14.12/manifest.nix
@@ -2,1227 +2,1257 @@
 { mirror }:
 [
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kgeography-14.12.0.tar.xz";
-    sha256 = "073svdm5jrh7z9l2rhggsbmbi2fmj2dpi5rps00s526pydmcvrf2";
-    name = "kgeography-14.12.0.tar.xz";
-    store = "/nix/store/zl3d71gpwgvwsr49akkhjqzgzjkaxqya-kgeography-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/pairs-14.12.1.tar.xz";
+    sha256 = "13byliibd6fwa8bsgka8hc64jkprmgsnqh9sks36w7ic22f32qhx";
+    name = "pairs-14.12.1.tar.xz";
+    store = "/nix/store/fsaycjsmkm1g92j3syc2a8nwdgfgs99g-pairs-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kmix-14.12.0.tar.xz";
-    sha256 = "0pxr78anrzkfqf4f7123cwa6hr8ibmms8swa9s93mz8971fml5lp";
-    name = "kmix-14.12.0.tar.xz";
-    store = "/nix/store/9r7qg92rwi1z8w8aapzlalm6bn0blhgj-kmix-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kgamma-14.12.1.tar.xz";
+    sha256 = "1ad2c1l2lbc2pdybavnnj834ww82rbm91k0wjgz25xc3l3gkrg9i";
+    name = "kgamma-14.12.1.tar.xz";
+    store = "/nix/store/4ggxl3vnlngg1p6irixa42as7gyp3c8k-kgamma-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kscd-14.12.0.tar.xz";
-    sha256 = "1qifazv16w27xpk7ddd9g5w7gbsix4zddw8f6y23g9jja479w3sv";
-    name = "kscd-14.12.0.tar.xz";
-    store = "/nix/store/4wkw3xdfyryfmr6fq1v4xr3y9xqbni8v-kscd-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ktux-14.12.1.tar.xz";
+    sha256 = "00x5jm26w1a214chdg1fkzki1z3h1dbw5qagal4lkcb98fi5sbcq";
+    name = "ktux-14.12.1.tar.xz";
+    store = "/nix/store/n68cvnv9h371cx7q5jqfqs2bdj1rqvyi-ktux-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kmousetool-14.12.0.tar.xz";
-    sha256 = "0zpjp85bdbi9whmxwg61k0rwri89p33h1q26n8s8ngaqswkfc36w";
-    name = "kmousetool-14.12.0.tar.xz";
-    store = "/nix/store/1210q7lvfm98fagny9wyv28bk1xva0vn-kmousetool-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/analitza-14.12.1.tar.xz";
+    sha256 = "0jgmjda5n5935v37jgaichk5hif67mzlyvxqmr19wwmbiqfbazx8";
+    name = "analitza-14.12.1.tar.xz";
+    store = "/nix/store/n8ayxw5rwzlyc015ff1lzwnd2wa3ss4x-analitza-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ksnakeduel-14.12.0.tar.xz";
-    sha256 = "0qrq4m0nja5qppd48j0f4zsx2sv8rq12f1gwmy74jb7szwqi3gda";
-    name = "ksnakeduel-14.12.0.tar.xz";
-    store = "/nix/store/0h0bl4jggadb79v5fbavzylw0gqfz8vq-ksnakeduel-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kubrick-14.12.1.tar.xz";
+    sha256 = "0c2ixhd3763pzy92z1ck638wggmq3h4jvnax5ralfhhvn9r2f5bj";
+    name = "kubrick-14.12.1.tar.xz";
+    store = "/nix/store/hz00x8miy3gw4gm2ylw0v90d8xnxxqml-kubrick-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/step-14.12.0.tar.xz";
-    sha256 = "1yyrd5186pby9lyy5yrzgqr45di8drh16fsf6xy7l3np0an069c7";
-    name = "step-14.12.0.tar.xz";
-    store = "/nix/store/if7r9l8nqc8hmrpwc08fpsyidxlz4jmi-step-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ksirk-14.12.1.tar.xz";
+    sha256 = "1sdd117xhn9jclqiczh1cr8apy0akwncmbj82gwm7i1qx31i55fx";
+    name = "ksirk-14.12.1.tar.xz";
+    store = "/nix/store/fv5vdi5m80l7hzkhkidyk5rd1srghl8x-ksirk-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kolourpaint-14.12.0.tar.xz";
-    sha256 = "0yahxql390rfslh2kdp754imlz464kj28fyhc4ym7xjgc77ib3ni";
-    name = "kolourpaint-14.12.0.tar.xz";
-    store = "/nix/store/c2fyksxbkhbh0q01w00b149g5nq6q7xm-kolourpaint-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/katomic-14.12.1.tar.xz";
+    sha256 = "1mjzm4v80cva7kfakjpjkd4sw4fdcyin5f2srck7fl0pnqdpnhqz";
+    name = "katomic-14.12.1.tar.xz";
+    store = "/nix/store/9wa79ygill8gb5n281cybrmj4zv627h9-katomic-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/klines-14.12.0.tar.xz";
-    sha256 = "0f81xk63f4xks0zgjnqa1vp3m27q02isl084ny5x3m4xr1w45sw8";
-    name = "klines-14.12.0.tar.xz";
-    store = "/nix/store/rhbrwk0n9174jrsxk1lr3r9ba9q7prk8-klines-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/jovie-14.12.1.tar.xz";
+    sha256 = "1xkmybfgn6mbrp6lx8ri0dzmz1nsvg9cxlxan4n5bzwd3zjpycjd";
+    name = "jovie-14.12.1.tar.xz";
+    store = "/nix/store/w4b045lmp2viqrvifkm11n282l5khwbd-jovie-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/krfb-14.12.0.tar.xz";
-    sha256 = "1ha9c28xyn0mac7fr4l0w0dgqzwlh2lkpsf13g3lgliy42xgij1q";
-    name = "krfb-14.12.0.tar.xz";
-    store = "/nix/store/rql6aqrjmzz1x6brp63njfqh9pm2gxk2-krfb-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdeartwork-14.12.1.tar.xz";
+    sha256 = "0jrdyy787wnqx31nrgmf7amhy5ix9w7anfnqrdn4w8yydpvghhqw";
+    name = "kdeartwork-14.12.1.tar.xz";
+    store = "/nix/store/ky4vpsb0mm22raiq0r6jfxjsdr5c0vmv-kdeartwork-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kalzium-14.12.0.tar.xz";
-    sha256 = "0rnaqxp2fx9f1yimrwh1pm4xr0v3qfq3f5y834n95pnmbjy14i6j";
-    name = "kalzium-14.12.0.tar.xz";
-    store = "/nix/store/c4p5jz3h3ff9x4j1scqnszjildf68h0n-kalzium-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kapman-14.12.1.tar.xz";
+    sha256 = "0bkpcjdcax6b3dp236ybaakpxz5b1vkrmmxpczvg6hf2cqwmlsv5";
+    name = "kapman-14.12.1.tar.xz";
+    store = "/nix/store/l5xwmjgcw6rbmmhy2m5z55hxcf9d12hv-kapman-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ksudoku-14.12.0.tar.xz";
-    sha256 = "0z0mpjc14c7dm6cxrj96cjcikwsfy331rhlzkgrprpip70ddw73p";
-    name = "ksudoku-14.12.0.tar.xz";
-    store = "/nix/store/5jaar9lxj1i9y2ja8n8za4xp7m8zf7b7-ksudoku-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkomparediff2-14.12.1.tar.xz";
+    sha256 = "0fjqsa83sqd7gcpm818yirnm077g6q616rh9676dzwv0cmc334zx";
+    name = "libkomparediff2-14.12.1.tar.xz";
+    store = "/nix/store/aixz1c1q6rnpqxm805xdirlqg47kw1kr-libkomparediff2-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/dolphin-plugins-14.12.0.tar.xz";
-    sha256 = "12q92782jzil2lgncyjdb97qb1ajbyd83hkr2d81v7ap3x1pnxc7";
-    name = "dolphin-plugins-14.12.0.tar.xz";
-    store = "/nix/store/28kw9q1zplvvx0xh2wjc53xxwxjqmqk0-dolphin-plugins-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-wallpapers-14.12.1.tar.xz";
+    sha256 = "1q28rb8a4rw6v5wvwri3aslc8xwbn0324b07lnkvn58alpmdga8v";
+    name = "kde-wallpapers-14.12.1.tar.xz";
+    store = "/nix/store/kx7kv61rc3ddz7gmm5k5cwp9zh3k70nk-kde-wallpapers-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kmag-14.12.0.tar.xz";
-    sha256 = "08ga05xm44gryf2w874z6jr9kiqaxwdmc7hlfq87am38lddvi2j2";
-    name = "kmag-14.12.0.tar.xz";
-    store = "/nix/store/kj84bc7sz9lfd4xc9i196f3643f5kfbd-kmag-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ark-14.12.1.tar.xz";
+    sha256 = "1fimg9f4l373l31kr59fvvsavssvn3ljdrxrgnl6a66v1gwgjsdp";
+    name = "ark-14.12.1.tar.xz";
+    store = "/nix/store/c21hgh72czi1nqr3lci8lynvsd3qkvzh-ark-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-runtime-14.12.0.tar.xz";
-    sha256 = "0rp8bd8ck3nljqivnkxlsk4ssj6jpn1fkv5zib5lxl6186z1gd13";
-    name = "kde-runtime-14.12.0.tar.xz";
-    store = "/nix/store/n5q5yfpywbbzkvkw1lshzhb9hhr3azd4-kde-runtime-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdesdk-thumbnailers-14.12.1.tar.xz";
+    sha256 = "1p3abcnidk07jgr9qn03zfnhqci27683gz25wy271v6gl7b0wp6c";
+    name = "kdesdk-thumbnailers-14.12.1.tar.xz";
+    store = "/nix/store/b867ygwgvr9g8j54s3gya7c2wpr9gwf8-kdesdk-thumbnailers-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/dragon-14.12.0.tar.xz";
-    sha256 = "0qjm1w6d72byz0l55zg49fbgn1b68zv5pa3f82vg2k1jd5llq920";
-    name = "dragon-14.12.0.tar.xz";
-    store = "/nix/store/0vvky15mznskm3qx83fw8bw0k2jvf820-dragon-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-wa-14.12.1.tar.xz";
+    sha256 = "0aq5n0n0saqkllkwpf9a5scjpsv4bxzx89z2a048kh76i8h9zr5p";
+    name = "kde-l10n-wa-14.12.1.tar.xz";
+    store = "/nix/store/hp6x10injwcygbd5zqvkkg2k85n62drw-kde-l10n-wa-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkomparediff2-14.12.0.tar.xz";
-    sha256 = "1jdn33gwsvsd77vl5ddr7i6f7hv3hv1isrxm5f5xw7ci209fmjiv";
-    name = "libkomparediff2-14.12.0.tar.xz";
-    store = "/nix/store/4sp5pmi6v91cvr1nd5jv9kvg8ccnbydc-libkomparediff2-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-it-14.12.1.tar.xz";
+    sha256 = "13z9gmaziyvw112phzxc7893lz6wh8q92gb3fj3hmdmzj0vfqv4r";
+    name = "kde-l10n-it-14.12.1.tar.xz";
+    store = "/nix/store/j8x84jy2x4fw72a2mj7zgzkbd2v430np-kde-l10n-it-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdesdk-kioslaves-14.12.0.tar.xz";
-    sha256 = "14y81xjim35n0fa31gnbcadm4wg47ww45ww0xglbz06kl5r6d1bs";
-    name = "kdesdk-kioslaves-14.12.0.tar.xz";
-    store = "/nix/store/q3qjhn08afbjmczcwbag38lmg2jm551q-kdesdk-kioslaves-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-km-14.12.1.tar.xz";
+    sha256 = "0fdns3fifr4ypz5mi798xc18miwlb7lqz22f18gnrza22vnzwi09";
+    name = "kde-l10n-km-14.12.1.tar.xz";
+    store = "/nix/store/yccjbanz6ijsf5rdd0n53cwygbv5jm4m-kde-l10n-km-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-sk-14.12.0.tar.xz";
-    sha256 = "0bkqhfwd01klrpp3kl6rmzlsypv4s1p1xrbgfbxxshvl30y7wq31";
-    name = "kde-l10n-sk-14.12.0.tar.xz";
-    store = "/nix/store/rwj90m2z3qwp41qz9v16qibm749v9sl0-kde-l10n-sk-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-pt-14.12.1.tar.xz";
+    sha256 = "13pzz23zf9nnl3a65nrpmwlpnkvr490vfs7yfvvr5w0nrqfwzhp6";
+    name = "kde-l10n-pt-14.12.1.tar.xz";
+    store = "/nix/store/mzfjypmyhmp3s7mnxk0mwf57s3l440c2-kde-l10n-pt-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-lv-14.12.0.tar.xz";
-    sha256 = "1ichscadbslhi1kd4llkfhzrnan1rdg7h4p00qjh471avh4y2yvf";
-    name = "kde-l10n-lv-14.12.0.tar.xz";
-    store = "/nix/store/hpyvxa93sbsglhbfjwkrh0n6wz301zi0-kde-l10n-lv-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ru-14.12.1.tar.xz";
+    sha256 = "1a5ygssdwkm9iqakl1w4pza70g1gwh7mzi6jzhbd4jsn740ykw0r";
+    name = "kde-l10n-ru-14.12.1.tar.xz";
+    store = "/nix/store/pjdp04f6m3ghqr23lyzxw7w0fgg5i6ll-kde-l10n-ru-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-hu-14.12.0.tar.xz";
-    sha256 = "0vq3p508c0qw5g15p8abzh4lhf3rxn7dvvm2hdabxkz3vy8jv7rf";
-    name = "kde-l10n-hu-14.12.0.tar.xz";
-    store = "/nix/store/51vzvra6blg8czcmc81kml9nbizpcnsl-kde-l10n-hu-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-de-14.12.1.tar.xz";
+    sha256 = "1iavp7xr2qv8i97sl1kpl9kasi21br91l3mdah382ayhaz5khnlb";
+    name = "kde-l10n-de-14.12.1.tar.xz";
+    store = "/nix/store/4j1r5xz2fslwv0di0dn9x8n49hrxizg4-kde-l10n-de-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-en_GB-14.12.0.tar.xz";
-    sha256 = "0j5j09idvamc99fpwgdn1i4hiqa6ahs7v3hdiqv0ryj7f2lffa13";
-    name = "kde-l10n-en_GB-14.12.0.tar.xz";
-    store = "/nix/store/ldz34hli053ylrnxxkrhclc5dr3q851r-kde-l10n-en_GB-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-uk-14.12.1.tar.xz";
+    sha256 = "1228lpwggkwz9rwnmrmrw4f72hcbng40g1q1bfhjzw078s7j6nxr";
+    name = "kde-l10n-uk-14.12.1.tar.xz";
+    store = "/nix/store/dz1zi3jrw92cgci5zc8nia3xzq1zykdf-kde-l10n-uk-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-hi-14.12.0.tar.xz";
-    sha256 = "0pdjhvgj148cvzqzzb3rp1110n49r8pbvar1bbphbjn0crhzdzq1";
-    name = "kde-l10n-hi-14.12.0.tar.xz";
-    store = "/nix/store/cspgr7l6h0hws4v2997381zwmsvy1gwa-kde-l10n-hi-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ja-14.12.1.tar.xz";
+    sha256 = "191whr3i7qkqj2wjzjqgagb1vs391x9sp688w56ynjjmh58vrvq1";
+    name = "kde-l10n-ja-14.12.1.tar.xz";
+    store = "/nix/store/ylf7xmqdh9yrz37yaq4f8nddap1gfanc-kde-l10n-ja-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ia-14.12.0.tar.xz";
-    sha256 = "0l0gksk62yhm15xcgvxzqr1b0lpmhqfcb72xf3gg6rlpsvl2rzx8";
-    name = "kde-l10n-ia-14.12.0.tar.xz";
-    store = "/nix/store/c4182ws7hvyq4vz9c8j4ld11msbl1cna-kde-l10n-ia-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-kk-14.12.1.tar.xz";
+    sha256 = "01ivq7g550i9ik18xnibn7xl5mmm237wrsksjm0xni18s89wwz8b";
+    name = "kde-l10n-kk-14.12.1.tar.xz";
+    store = "/nix/store/b6n06i5p82k6fq4p4rpl7bf0cyklazxb-kde-l10n-kk-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-zh_TW-14.12.0.tar.xz";
-    sha256 = "19af76nf27a0fv4gj8g11r6brkd1if6xlsh2yk8ds2fp285fz4k2";
-    name = "kde-l10n-zh_TW-14.12.0.tar.xz";
-    store = "/nix/store/djvk3vqf8wvfdk6gwyp09nl23cmrn9kv-kde-l10n-zh_TW-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-pl-14.12.1.tar.xz";
+    sha256 = "0ni41lp6l4l3pa1xf6kkim2k5qcvapm2g65nh5hryiwx9dpgkimv";
+    name = "kde-l10n-pl-14.12.1.tar.xz";
+    store = "/nix/store/ysarksjh5lcm2yhbphrsqhyzmlp6qclr-kde-l10n-pl-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-zh_CN-14.12.0.tar.xz";
-    sha256 = "1w4gzxn7q8h35rqk37h2nqrw977ifqi4spfv88qxwkbmv4vyjidv";
-    name = "kde-l10n-zh_CN-14.12.0.tar.xz";
-    store = "/nix/store/ziz519gw03x291mmisdph7m9d7s7rh98-kde-l10n-zh_CN-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-sv-14.12.1.tar.xz";
+    sha256 = "1r84629cv7c0lkfxii0q133cl710rgiqp5iylb3w32h7c1ji4x19";
+    name = "kde-l10n-sv-14.12.1.tar.xz";
+    store = "/nix/store/zpq7ayj7ihr1xw4ihcnckqvnagl28lk0-kde-l10n-sv-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-kk-14.12.0.tar.xz";
-    sha256 = "1h9v15ckbp82chasgjpsj4gazhlknlj3mclyh8vf1m6gyyk0qkid";
-    name = "kde-l10n-kk-14.12.0.tar.xz";
-    store = "/nix/store/gvjkyvqmw5xzs14s6v8lcv9f3ch4ig7a-kde-l10n-kk-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ca-14.12.1.tar.xz";
+    sha256 = "1xprgp7l1h7wkfjh6v3yya9xw3r60vhsyk3ly38vcwxy5b6fjigd";
+    name = "kde-l10n-ca-14.12.1.tar.xz";
+    store = "/nix/store/g5pcas9cz1yq6qz9883l2djfpb77li8a-kde-l10n-ca-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-uk-14.12.0.tar.xz";
-    sha256 = "0qsg9mag45vvy662skypj0b9gq6xyw4scq9ik02i8pzw113c82g5";
-    name = "kde-l10n-uk-14.12.0.tar.xz";
-    store = "/nix/store/j82azvy230w4pxs0mn1l1nwjir87b1y0-kde-l10n-uk-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-da-14.12.1.tar.xz";
+    sha256 = "0b38wgm8f23l9ya9h67m6zm785fmqi7737xfphjmrjh2i13gxpbl";
+    name = "kde-l10n-da-14.12.1.tar.xz";
+    store = "/nix/store/v6hb004qp3i0p4vp1yslnmz4clb66p8d-kde-l10n-da-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-sl-14.12.0.tar.xz";
-    sha256 = "15k3bwk2cg5h00qb0pfrmj11s220bmyrfk9xsif2y2ycv7vlfcsa";
-    name = "kde-l10n-sl-14.12.0.tar.xz";
-    store = "/nix/store/z1xliqbv24xpp49dbzbxd23xfnzal6pc-kde-l10n-sl-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-he-14.12.1.tar.xz";
+    sha256 = "0ynvsrczdraf55gaiwbv9nzwy548zkkbdh475frqfmalzh9b7jww";
+    name = "kde-l10n-he-14.12.1.tar.xz";
+    store = "/nix/store/33f2k043b8gi64mr4wwrs6pwp5b9bq7h-kde-l10n-he-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-eu-14.12.0.tar.xz";
-    sha256 = "007k5rm35xvbrb978vvd23azvsqhjb6fyxyqk4jpv5zbl4i8ld3v";
-    name = "kde-l10n-eu-14.12.0.tar.xz";
-    store = "/nix/store/ckh5wksqrnr2cpl1g5rla4ljxglm4p5c-kde-l10n-eu-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-lv-14.12.1.tar.xz";
+    sha256 = "0x3rlallirrzgn8gfyssyvaj3zaji672n6hfacp2djpfzbfwqq6l";
+    name = "kde-l10n-lv-14.12.1.tar.xz";
+    store = "/nix/store/7hlk5vyd3pl9rdp22ybsj868w6s7sfz0-kde-l10n-lv-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-hr-14.12.0.tar.xz";
-    sha256 = "14l3yxf4k42qhks0a9rbjmzm95rixqgi6ph34arqvs5w7lyfqk61";
-    name = "kde-l10n-hr-14.12.0.tar.xz";
-    store = "/nix/store/3ykvksf5jf6nd449i5w650hk96awix8h-kde-l10n-hr-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-hu-14.12.1.tar.xz";
+    sha256 = "061kyzz24f6bink3sm4p7q959977ril3m86lm8fa1ddnccw7ya46";
+    name = "kde-l10n-hu-14.12.1.tar.xz";
+    store = "/nix/store/b2v25j4hlsl7lqb77wk7sj1j5z9q7ldm-kde-l10n-hu-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-es-14.12.0.tar.xz";
-    sha256 = "1ln5l58cikgih5s4vpz40w1y2zrr1r1zvpq2k8kfxl0y160k5lkn";
-    name = "kde-l10n-es-14.12.0.tar.xz";
-    store = "/nix/store/jmvpyxx9cixy03md50a3cabxzllvaxq9-kde-l10n-es-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-sr-14.12.1.tar.xz";
+    sha256 = "16kcpilb4mp4cfgklc4dr6y389hlmzvwx8wp0y3i2w1r18nwd8m8";
+    name = "kde-l10n-sr-14.12.1.tar.xz";
+    store = "/nix/store/8a3pmbwm8k7g951yi5d3mv57y9vxn84z-kde-l10n-sr-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-fa-14.12.0.tar.xz";
-    sha256 = "0gkk8wv5g4f5ilnky79hph3aq5867hz76kmxcrgx51apwlk58k0l";
-    name = "kde-l10n-fa-14.12.0.tar.xz";
-    store = "/nix/store/nj1ggdjryblhrlgrngcdx5gx38yfx92z-kde-l10n-fa-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-is-14.12.1.tar.xz";
+    sha256 = "14r5wrkr39cipx40hqqcx12cvv0vql829689yiy97ypcg4bqndma";
+    name = "kde-l10n-is-14.12.1.tar.xz";
+    store = "/nix/store/l4fy9j1aix7fyisan5f2pa4273misph2-kde-l10n-is-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-bs-14.12.0.tar.xz";
-    sha256 = "12xxkgba26ksbyk0zkxvx3wn28jvsxwb12kynwz7010fxc1cny5x";
-    name = "kde-l10n-bs-14.12.0.tar.xz";
-    store = "/nix/store/j2wwsavbw99h7ca53xv9lgnk46pilrqj-kde-l10n-bs-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-mr-14.12.1.tar.xz";
+    sha256 = "1nvaxd38c4f9kkhkrv4bb1aczi1iv1bp16kmm47s1y6kzb93zq9h";
+    name = "kde-l10n-mr-14.12.1.tar.xz";
+    store = "/nix/store/vk6fz8gixl7wv6w20h4inn984839lkkk-kde-l10n-mr-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ca-14.12.0.tar.xz";
-    sha256 = "19vifinrmac198np588xkhyzmr6595ksh4c96cqkpvm0j8n3gv50";
-    name = "kde-l10n-ca-14.12.0.tar.xz";
-    store = "/nix/store/cbxw10427847fgj6c0fbhscy9bzr7kq1-kde-l10n-ca-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-gl-14.12.1.tar.xz";
+    sha256 = "1xjh19c7rjd5k3v3c7g0ljz1kz5vv3zhji4rm84j30z12cks3nhh";
+    name = "kde-l10n-gl-14.12.1.tar.xz";
+    store = "/nix/store/0f4agkrcrb1cn6sdgdpj1bwln6f2ra5i-kde-l10n-gl-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-wa-14.12.0.tar.xz";
-    sha256 = "1kj5di82pzshxmr2zzdjjpmw6mmxgqqm9m1i3jw37i1w8cf6mlrj";
-    name = "kde-l10n-wa-14.12.0.tar.xz";
-    store = "/nix/store/ylyqnihvclncdxh1c39s9qr5gjd7jyqr-kde-l10n-wa-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-cs-14.12.1.tar.xz";
+    sha256 = "1qg9y5173374fpf6yk4v8mlsqdjzp8inirp08qx0lh33jd6rpddb";
+    name = "kde-l10n-cs-14.12.1.tar.xz";
+    store = "/nix/store/3nk8pxfypvnwbcszm33fn3j7f0kmgdji-kde-l10n-cs-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-pl-14.12.0.tar.xz";
-    sha256 = "0a8bxgxhz58zmhdn65yvf699iczv4cgfwykr88kisqyzm2893fqb";
-    name = "kde-l10n-pl-14.12.0.tar.xz";
-    store = "/nix/store/id48xc3pblhjpkwgkhm1r430dgz187zr-kde-l10n-pl-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-en_GB-14.12.1.tar.xz";
+    sha256 = "04b7amh2247ksr414m3x7bc4p22xm6kxncsax9ggapx613flb2zc";
+    name = "kde-l10n-en_GB-14.12.1.tar.xz";
+    store = "/nix/store/i5vsmw062i49ki35qqyi0ix6x5fl4jvg-kde-l10n-en_GB-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-pa-14.12.0.tar.xz";
-    sha256 = "08i35jl5yyb8pirwj9pqsw8ahv8c040ybjsmj7hisga55jqk8rma";
-    name = "kde-l10n-pa-14.12.0.tar.xz";
-    store = "/nix/store/rld59v1fk65947nx21k3abr20wid4z4m-kde-l10n-pa-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-sk-14.12.1.tar.xz";
+    sha256 = "0ic2y081699mv16hpkb3ivdvd4ph51wz3md5bz65pfz404gn7krf";
+    name = "kde-l10n-sk-14.12.1.tar.xz";
+    store = "/nix/store/p2jc4kci6k5kn1ihy9yv5inp4p4g01n9-kde-l10n-sk-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-is-14.12.0.tar.xz";
-    sha256 = "12wi40pw25h82n85frndzdgr6na9kmw2gj66gwsr4qg7mmfyrrr9";
-    name = "kde-l10n-is-14.12.0.tar.xz";
-    store = "/nix/store/ydi6f76dirkhlqxndfva205bmp2qpbs1-kde-l10n-is-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ga-14.12.1.tar.xz";
+    sha256 = "0794p0dqa1nnkwwc2ipslzhaakcx3r4b6s03hf7m14r58wmvws28";
+    name = "kde-l10n-ga-14.12.1.tar.xz";
+    store = "/nix/store/4kbdmqqmv1slh4z56rifg8sw0a9980m4-kde-l10n-ga-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ca@valencia-14.12.0.tar.xz";
-    sha256 = "1zan2sg6dnfxkvs71m55b05f1rj1jnfwhpym7zwiwk5fq77ql7wh";
-    name = "kde-l10n-ca_valencia-14.12.0.tar.xz";
-    store = "/nix/store/vfds2vval326ayks5ksiggmczh30p24i-kde-l10n-ca_valencia-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-sl-14.12.1.tar.xz";
+    sha256 = "0nv2yrk99dkvb49ww6l6za0czy89p1nsilm56f4mdgbvrgzwk9zp";
+    name = "kde-l10n-sl-14.12.1.tar.xz";
+    store = "/nix/store/hdyxfm2wnigh8wb3ay8y8v7psjrbijy7-kde-l10n-sl-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-nl-14.12.0.tar.xz";
-    sha256 = "00p18abfs8hhivngrm78sbq24i25j0jkah3s1389305b1vdychz3";
-    name = "kde-l10n-nl-14.12.0.tar.xz";
-    store = "/nix/store/406dyfjsy60k4arch0v4xmzwcpi11js1-kde-l10n-nl-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-nb-14.12.1.tar.xz";
+    sha256 = "0zj66ydg5pwlx3hwwdxz6i8m330wz0w2l2p4fvf4kjvy49cafrmd";
+    name = "kde-l10n-nb-14.12.1.tar.xz";
+    store = "/nix/store/ln3d7jpln9kl947fhgknbhg0rh6lnxds-kde-l10n-nb-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-cs-14.12.0.tar.xz";
-    sha256 = "04nbwi367kwxf61kxcbswv8ijxcfs7zb82fnjzxn7m4v2p8xhlzk";
-    name = "kde-l10n-cs-14.12.0.tar.xz";
-    store = "/nix/store/aabll4xlw2xi1x19gc19n1k9cgs4mp9q-kde-l10n-cs-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ko-14.12.1.tar.xz";
+    sha256 = "08q0d0q2cm2bmdwwmyavzb07wlbnf5lpl071gjm146kzk0y1kmpg";
+    name = "kde-l10n-ko-14.12.1.tar.xz";
+    store = "/nix/store/vw8kpmpiyrrqch5wb4164yv0jhkdkpkk-kde-l10n-ko-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-da-14.12.0.tar.xz";
-    sha256 = "0j2llvmymsmiv9agsvhpzhnr6gvq61dyj2af2i5ih96mg3ycvzl1";
-    name = "kde-l10n-da-14.12.0.tar.xz";
-    store = "/nix/store/pcq67rb79d0cmz8q9c9h62hw3n7dkgvb-kde-l10n-da-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ro-14.12.1.tar.xz";
+    sha256 = "0xprq9jw94i38aaq1drkv1qpgf3rf75745zlagzb430jr1a285lb";
+    name = "kde-l10n-ro-14.12.1.tar.xz";
+    store = "/nix/store/87kmgghdnkmzvdbk611qmv2nav8m2f0p-kde-l10n-ro-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-it-14.12.0.tar.xz";
-    sha256 = "13aw67x3ggzhqhfy6gmka3p7rmp26vid6zpz6f1qacp5a0nqip79";
-    name = "kde-l10n-it-14.12.0.tar.xz";
-    store = "/nix/store/asgl8c398kyh16jgm5sppm64yhvpiahh-kde-l10n-it-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ug-14.12.1.tar.xz";
+    sha256 = "1am6yr3qq4l2wgpphxhqfj8ydndvjxmc3cl4gz6zlkddaw4pv5kr";
+    name = "kde-l10n-ug-14.12.1.tar.xz";
+    store = "/nix/store/h8wfla9jsbhfjvjfnca6yjwpcc90nb5m-kde-l10n-ug-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-fr-14.12.0.tar.xz";
-    sha256 = "019f9b8n6x264ak0dfb79yq5f7wz6l8i9kswnaxflaq683j3r7cq";
-    name = "kde-l10n-fr-14.12.0.tar.xz";
-    store = "/nix/store/vg28z61p89bdsxpdhiip20zvwdjnqzrm-kde-l10n-fr-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-hr-14.12.1.tar.xz";
+    sha256 = "0hjhzf77mckh9xqqxn54w47lsn3fwl2p4rfk22ijlliglrylpajv";
+    name = "kde-l10n-hr-14.12.1.tar.xz";
+    store = "/nix/store/mja592hds8ajqsx96wb1zxph1n0pxqb0-kde-l10n-hr-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ja-14.12.0.tar.xz";
-    sha256 = "0f8yjf18pnx316mrgvk1365cqjqdf55vfap069sv0i0aa4qwfsk8";
-    name = "kde-l10n-ja-14.12.0.tar.xz";
-    store = "/nix/store/p1saz1zlbf9pzd7nkgrj1mjcg1gaj316-kde-l10n-ja-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-pa-14.12.1.tar.xz";
+    sha256 = "0sr6pygs0lk1ar2zn6966ngaf9vjfy207i1bgg6gr3559v5wkx8x";
+    name = "kde-l10n-pa-14.12.1.tar.xz";
+    store = "/nix/store/9vay8airc00fg0d91lpp84l21akqxn27-kde-l10n-pa-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-et-14.12.0.tar.xz";
-    sha256 = "1jgmggjksfrza100xaj5r7k4rasfkwyqzs724ln24zn833gwi9rm";
-    name = "kde-l10n-et-14.12.0.tar.xz";
-    store = "/nix/store/0v0sfkwkzlshqzbkr48vzkwqwpaqfd8y-kde-l10n-et-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-id-14.12.1.tar.xz";
+    sha256 = "018yvdp7l9qjaj7niyjas87dhna1xr0mikpdycw5dbwchpizlr53";
+    name = "kde-l10n-id-14.12.1.tar.xz";
+    store = "/nix/store/sx4w67x5xq87ragvsysg4jwcpvrk674p-kde-l10n-id-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ar-14.12.0.tar.xz";
-    sha256 = "1jic5733gnj4m88nk415z3klnk98jvw6fqkgn183d662c25ikpnx";
-    name = "kde-l10n-ar-14.12.0.tar.xz";
-    store = "/nix/store/isdhwkdw7daa041k4rgjabp0q1hqdb5k-kde-l10n-ar-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-bs-14.12.1.tar.xz";
+    sha256 = "0ybh9wyhym05rlc3s0kl9lh07y96nyl3p4lifj13lcqi975mgnp9";
+    name = "kde-l10n-bs-14.12.1.tar.xz";
+    store = "/nix/store/l9cx18xxg7ly9nrsfi1lj9vxzg19h9sq-kde-l10n-bs-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-tr-14.12.0.tar.xz";
-    sha256 = "0m252fj9g17jkwrl6fzi63sl2h5z24sv6d7sc30hx6zdds5l7q5c";
-    name = "kde-l10n-tr-14.12.0.tar.xz";
-    store = "/nix/store/fqbxd3r3ir5qnlxns1xl5iji4a0iir5b-kde-l10n-tr-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-pt_BR-14.12.1.tar.xz";
+    sha256 = "1wbgns7pq0jxjffgvr6hgfg3san1k2c7wppsvn2cpjiph0v4azz9";
+    name = "kde-l10n-pt_BR-14.12.1.tar.xz";
+    store = "/nix/store/59bsq0cq07hc9apbfdmaa66jg5n8wlwg-kde-l10n-pt_BR-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-de-14.12.0.tar.xz";
-    sha256 = "00gqhi3xlqh82ix2hbvry4z6akb9w4k7zr5b0c6h5rqmfwqplzyn";
-    name = "kde-l10n-de-14.12.0.tar.xz";
-    store = "/nix/store/fmfy2il2akvkfrmcnhk3v794i04iqr09-kde-l10n-de-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-bg-14.12.1.tar.xz";
+    sha256 = "0m404hxz8dskbdsni021703vdn4lvwpf88hwrdrfnhcv06jazjiq";
+    name = "kde-l10n-bg-14.12.1.tar.xz";
+    store = "/nix/store/9xiaf2c0lbxy65vrx6hdh884ky6h2s79-kde-l10n-bg-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-nn-14.12.0.tar.xz";
-    sha256 = "1aan8fca8691ly686i8k9f485jshircl3kl7rapr8lb3kwlj1a91";
-    name = "kde-l10n-nn-14.12.0.tar.xz";
-    store = "/nix/store/6l2hnsqkmzn7j599g9fiazal943h9s1b-kde-l10n-nn-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-nds-14.12.1.tar.xz";
+    sha256 = "09r79l4ngcsnya6kqj5hj69xq00bf4ndxgkkplwiq137zqamqcfl";
+    name = "kde-l10n-nds-14.12.1.tar.xz";
+    store = "/nix/store/m8ahg0qxpv2hskl9dl7dgch10adxfia5-kde-l10n-nds-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-sv-14.12.0.tar.xz";
-    sha256 = "0qk849zz44v8v1vq7gq6jhfm52pdqynarxsdwpmzi3ad1yjxz5nz";
-    name = "kde-l10n-sv-14.12.0.tar.xz";
-    store = "/nix/store/y5jd728q88j34znsnwpnqx60jdprpisc-kde-l10n-sv-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-zh_TW-14.12.1.tar.xz";
+    sha256 = "1azwmzg47pk4b23hpnpic3c8phnfz4iy3n6lv50sz98b9whkmf0s";
+    name = "kde-l10n-zh_TW-14.12.1.tar.xz";
+    store = "/nix/store/mq5v891rzj692h61aak71g71iy963ayw-kde-l10n-zh_TW-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ko-14.12.0.tar.xz";
-    sha256 = "0l3rhk94bxha9anpncgkl2v1bwxdcarpn3i9qv4sxa5mxhyii6b1";
-    name = "kde-l10n-ko-14.12.0.tar.xz";
-    store = "/nix/store/bnrbvc5zm0f1zq09wrgz76m4fy7p2nvb-kde-l10n-ko-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-nn-14.12.1.tar.xz";
+    sha256 = "1xp44glwk6nnnavw0lrl7ssl5miqfd7b093chfz35g2g92nyaa3g";
+    name = "kde-l10n-nn-14.12.1.tar.xz";
+    store = "/nix/store/gprdva58d383n4ka677pdbpaz8l05w8i-kde-l10n-nn-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ug-14.12.0.tar.xz";
-    sha256 = "1sih3ci4718mbrm8vgambxhn822pnaqvazcdrpdwpgnn1dc76c25";
-    name = "kde-l10n-ug-14.12.0.tar.xz";
-    store = "/nix/store/qzpdx97b076fs5nxqc3r59m3lall2vyx-kde-l10n-ug-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ia-14.12.1.tar.xz";
+    sha256 = "1kjjg4z4y0fh4kyzy9vzxlw47xkiirh207d7x0b94nksxzbqwg67";
+    name = "kde-l10n-ia-14.12.1.tar.xz";
+    store = "/nix/store/jhv6zy04igavcq0dxsg9kk3vfh2063m9-kde-l10n-ia-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-sr-14.12.0.tar.xz";
-    sha256 = "1sppkdrd8jja61ac19bqcqzgy78b13k2klxdss9474q6i08lxpq7";
-    name = "kde-l10n-sr-14.12.0.tar.xz";
-    store = "/nix/store/6cm722b2bxpa6kl6rncskwzhyfhq7a5v-kde-l10n-sr-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-tr-14.12.1.tar.xz";
+    sha256 = "1kdxps75gv2vlf98f958llkk161z2y908bg1fdq4rgdh1n3bylkh";
+    name = "kde-l10n-tr-14.12.1.tar.xz";
+    store = "/nix/store/hy0v61dnnmpbj84a4imvgxqx3y0fd5qg-kde-l10n-tr-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-gl-14.12.0.tar.xz";
-    sha256 = "051kr7wn8bfgga1a09dhyfypbvs5yysv6ipry34bhpjssvbb5ypp";
-    name = "kde-l10n-gl-14.12.0.tar.xz";
-    store = "/nix/store/cllqcfj5wpnbzm0aphq6plc30xcx5w35-kde-l10n-gl-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ar-14.12.1.tar.xz";
+    sha256 = "121dblyh53fb3qirg7s9givqcn0xswdj2hrnqc8s2x2qas74v6a9";
+    name = "kde-l10n-ar-14.12.1.tar.xz";
+    store = "/nix/store/jmjbgfmqvcqd1sxdj0a7c73a9yqyzvpz-kde-l10n-ar-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-id-14.12.0.tar.xz";
-    sha256 = "066mzvykk9x7nnmamdiv7vkq0glj5311l6qrzk7n0m7fww54nhn7";
-    name = "kde-l10n-id-14.12.0.tar.xz";
-    store = "/nix/store/px1ld24ygmjbwaf84cgp0h5sz9akznhx-kde-l10n-id-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-zh_CN-14.12.1.tar.xz";
+    sha256 = "0cyi0g55xln8smnlnhl0vfpi0jrihnfp3vrv6j2gz30zzfgkw9dp";
+    name = "kde-l10n-zh_CN-14.12.1.tar.xz";
+    store = "/nix/store/b9dqgb7nsfgyzhr4vw7fnl287spyjigg-kde-l10n-zh_CN-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-pt_BR-14.12.0.tar.xz";
-    sha256 = "1xyk76xlq57imxj04rw7rp03s6pb8hyrm243jvjbh2vrqr9039dg";
-    name = "kde-l10n-pt_BR-14.12.0.tar.xz";
-    store = "/nix/store/47vvc5hqzixqwrw4v79sxkj30l44fbrp-kde-l10n-pt_BR-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-es-14.12.1.tar.xz";
+    sha256 = "11i4xmsigmi9mqbc5x9l96vsrfh6709fbbfpqa6b28a5jif9anmr";
+    name = "kde-l10n-es-14.12.1.tar.xz";
+    store = "/nix/store/0ycvh7sgyhjqffzq5ff5mjnv0y4f8pxy-kde-l10n-es-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ru-14.12.0.tar.xz";
-    sha256 = "0fs67hkj2a0ks0y50jck50mkk24q48n4wr64kz6vm49amyyn9am0";
-    name = "kde-l10n-ru-14.12.0.tar.xz";
-    store = "/nix/store/q6qg842pzx6sm9nihr93gk67hhicrkck-kde-l10n-ru-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-et-14.12.1.tar.xz";
+    sha256 = "0c8vhbi1bi29krh1sway8z0536cn507i1lp8jffb4mk953mm5y9n";
+    name = "kde-l10n-et-14.12.1.tar.xz";
+    store = "/nix/store/9rbki0767k1hirpx7530lqcw74bfy2b1-kde-l10n-et-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-nb-14.12.0.tar.xz";
-    sha256 = "0nfwwzpqw4yh73frjkqrzwx0zbb4z94bf0bhij0larkldrxmzk69";
-    name = "kde-l10n-nb-14.12.0.tar.xz";
-    store = "/nix/store/0gq63i4449yc84xv6dgxpwdfj59h1xc0-kde-l10n-nb-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-fr-14.12.1.tar.xz";
+    sha256 = "1s2glywjbrr2q6ssmalblschrgny4rk3q3aws2ffrrlkanx0qyva";
+    name = "kde-l10n-fr-14.12.1.tar.xz";
+    store = "/nix/store/pq8r37pcg05p9rc5prcy9r2f5mby7m0z-kde-l10n-fr-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-bg-14.12.0.tar.xz";
-    sha256 = "10yzxd178vv232wizchr9sjl0cm3bvnlr3x20s9hmqz2jl7mvfdg";
-    name = "kde-l10n-bg-14.12.0.tar.xz";
-    store = "/nix/store/v87pisprhnhzwfydk2clvcfmnyshyg14-kde-l10n-bg-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-fa-14.12.1.tar.xz";
+    sha256 = "0pj3klcdlash8wgvz75nw009jz63rblv038yhrh1qsidjw4vsl85";
+    name = "kde-l10n-fa-14.12.1.tar.xz";
+    store = "/nix/store/k0amn3lcd7xcssqh8fs46swa9jmksv9x-kde-l10n-fa-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-mr-14.12.0.tar.xz";
-    sha256 = "1hhxllasrkcjgwxabi5mp91j9n2dskdyjvjhfkna2his9rhk3y9p";
-    name = "kde-l10n-mr-14.12.0.tar.xz";
-    store = "/nix/store/6bb09s9fkvpwywjcdq32155v53lrdslw-kde-l10n-mr-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-lt-14.12.1.tar.xz";
+    sha256 = "0k4m1ixlnmmgbznhgvbmfss0c1fynd492sylcvbsrnqcawq3fqdz";
+    name = "kde-l10n-lt-14.12.1.tar.xz";
+    store = "/nix/store/cqbsi6sr0mcl3pnzlk0w52disg2xgm1i-kde-l10n-lt-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-el-14.12.0.tar.xz";
-    sha256 = "0pll4srqn5mq05p2xrx4bbk8kazw9a789bil9i2scidm4wif52br";
-    name = "kde-l10n-el-14.12.0.tar.xz";
-    store = "/nix/store/ynncyff6ymil5wvlxdaj8fpk1pj178gy-kde-l10n-el-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-nl-14.12.1.tar.xz";
+    sha256 = "0m0hwib0v5j2bmgkgwjzhbhqnyk8gcm46969rr2qf51snrvynlax";
+    name = "kde-l10n-nl-14.12.1.tar.xz";
+    store = "/nix/store/8pw7v2ccr5vgl6ic7dnlm5xcqgkbvxyr-kde-l10n-nl-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ga-14.12.0.tar.xz";
-    sha256 = "1nhs3x6f1qm3py8i8qg6pxz0nb6yjkbga4kyq5csy1hn2pdc9ddj";
-    name = "kde-l10n-ga-14.12.0.tar.xz";
-    store = "/nix/store/pgfi69ml2azvnnysm7p2wzak5kvb7bjl-kde-l10n-ga-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-eu-14.12.1.tar.xz";
+    sha256 = "0wcax8gnnk6rwpfl6ph8z5i013rmh08pr159nxpakdsvbcn5ma5v";
+    name = "kde-l10n-eu-14.12.1.tar.xz";
+    store = "/nix/store/vplfymrx36jk65b0xjmzh2g4l9ky7dfm-kde-l10n-eu-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-km-14.12.0.tar.xz";
-    sha256 = "19866fn5ycw5p8cza95qxcxja0mq3ib5kah3c4cgf7jwc5w36r0a";
-    name = "kde-l10n-km-14.12.0.tar.xz";
-    store = "/nix/store/njsa897hga4nf6hkni60bzcjk6619d81-kde-l10n-km-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-ca@valencia-14.12.1.tar.xz";
+    sha256 = "10r6zkisnm4rcyzdxs0jbilbqg78qr9rzj5901q16kz01nm2fpfq";
+    name = "kde-l10n-ca_valencia-14.12.1.tar.xz";
+    store = "/nix/store/xdh9f96r2l1fnj1z7dl4321aj362kjph-kde-l10n-ca_valencia-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-fi-14.12.0.tar.xz";
-    sha256 = "00xhy8rwj1h0bp6i0c8xf4nr24rlf6ixh1lyhizi32qqgrc9hyz9";
-    name = "kde-l10n-fi-14.12.0.tar.xz";
-    store = "/nix/store/jfa7jq671wg0iwq93nvk478ji4rphbif-kde-l10n-fi-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-el-14.12.1.tar.xz";
+    sha256 = "022kr5cvlz8hxj3s74my680ghp23lj8amykzgr5z9i996q2hs6ps";
+    name = "kde-l10n-el-14.12.1.tar.xz";
+    store = "/nix/store/p9a3lyi934i4pc5p8433firhkcs0ybn3-kde-l10n-el-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-nds-14.12.0.tar.xz";
-    sha256 = "0f3c87pq8p9045vvvzsr9y7fn58ai5qma9q7nwcj6xzg7jr9rdly";
-    name = "kde-l10n-nds-14.12.0.tar.xz";
-    store = "/nix/store/w8cwavxcqpi7v95cf616iz3j86f032jp-kde-l10n-nds-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-fi-14.12.1.tar.xz";
+    sha256 = "1sxs5z3dkx7hb8l7ilrhzvl2ip02fsb24iqgh0gadqwdfj46gwjn";
+    name = "kde-l10n-fi-14.12.1.tar.xz";
+    store = "/nix/store/9f3cb3yksriwphrnkmn1knrq0108ka4p-kde-l10n-fi-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-ro-14.12.0.tar.xz";
-    sha256 = "15x752gv0mkqj20ljj8kkl7vd5g638ak6hayhx1nxq3vv1l69xrc";
-    name = "kde-l10n-ro-14.12.0.tar.xz";
-    store = "/nix/store/3gcxdfpl66cf9yff34asv5qnivd3n40c-kde-l10n-ro-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-l10n/kde-l10n-hi-14.12.1.tar.xz";
+    sha256 = "0a5ilahwh6wpxg4mb3wqg079qfvcxg7zqblwyx6mdwh4d2ly5y1f";
+    name = "kde-l10n-hi-14.12.1.tar.xz";
+    store = "/nix/store/pfswxr29nz9qylmb7n83cnap95khz248-kde-l10n-hi-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-he-14.12.0.tar.xz";
-    sha256 = "1sik9jgc2dwv77hngssnjp8s82nhb3xmk2g0hh3gss6sjazq876w";
-    name = "kde-l10n-he-14.12.0.tar.xz";
-    store = "/nix/store/3s7pvyh545f6byl7bzvla4jpcw8mcsfk-kde-l10n-he-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/granatier-14.12.1.tar.xz";
+    sha256 = "0lifihkssp0g30kv3iigbpr9ghdwwykmzfiv4qwsxaxadil9qqlm";
+    name = "granatier-14.12.1.tar.xz";
+    store = "/nix/store/ychwcs2gn4mgmhza315nmf2z35c0ibb7-granatier-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-lt-14.12.0.tar.xz";
-    sha256 = "11algg7kh4y5j9g2pk9v4lhiwk09d52qyhhsm9b50q3q98p936fq";
-    name = "kde-l10n-lt-14.12.0.tar.xz";
-    store = "/nix/store/r897k5j88ss6bbm26km68kb4n5wxdd2b-kde-l10n-lt-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kamera-14.12.1.tar.xz";
+    sha256 = "1avmsy622rnyyvsx9zwspqx9g4mb5wzc74mvcjrivi3c3mcz2ng6";
+    name = "kamera-14.12.1.tar.xz";
+    store = "/nix/store/c1n1s1hbj8q4smgxnd4kka9qidh0rvvw-kamera-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-l10n/kde-l10n-pt-14.12.0.tar.xz";
-    sha256 = "14mk3lmlfh9jf760c49gx7yvyx60smlqm5ca9szpgdlby3h5g1kq";
-    name = "kde-l10n-pt-14.12.0.tar.xz";
-    store = "/nix/store/xz7sds066nn6ihhqbqli6qmy12skmp50-kde-l10n-pt-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kfloppy-14.12.1.tar.xz";
+    sha256 = "1ky8n0zk07d3cnap8f3zw5qck2kw4l0dql0fnbk3s58r982af2fd";
+    name = "kfloppy-14.12.1.tar.xz";
+    store = "/nix/store/bl5csvnm20xxaqz5p7d3ymnkbd0df1p1-kfloppy-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kremotecontrol-14.12.0.tar.xz";
-    sha256 = "0gifc5dw9m4p4f4xai1hksx25ny804zx68skaxg1hwahglpwfa34";
-    name = "kremotecontrol-14.12.0.tar.xz";
-    store = "/nix/store/3jdpjfwc2plf52v4l8z8ay4771pyhb3p-kremotecontrol-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdepimlibs-4.14.4.tar.xz";
+    sha256 = "04c53ms91r8bpxgn305zzvagi30jli7217kvgdy4z4il6wnvns8r";
+    name = "kdepimlibs-4.14.4.tar.xz";
+    store = "/nix/store/v157pqk6clf9yn21cdbvxxvh0sn892rd-kdepimlibs-4.14.4.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kgpg-14.12.0.tar.xz";
-    sha256 = "1vixqnrpfszajw7gh98vvq0kh3r8x3m43fifwk64bfx62g0p2hrs";
-    name = "kgpg-14.12.0.tar.xz";
-    store = "/nix/store/76wflnqgvzgj6239fvv4sy1wxhb46gn4-kgpg-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkipi-14.12.1.tar.xz";
+    sha256 = "01bpjh40p5cwli018sgyn6jgis1l83icikabcw6vxkp8vsn3q6yg";
+    name = "libkipi-14.12.1.tar.xz";
+    store = "/nix/store/7amx4gdg85lw28amb0v3nd92hk71lphs-libkipi-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kfourinline-14.12.0.tar.xz";
-    sha256 = "0bxyjwj6a3ddrbkp0d08jpl1h6yhs1mxfvxfw8dzphlal84x3342";
-    name = "kfourinline-14.12.0.tar.xz";
-    store = "/nix/store/hagccwn7b0nhqmxmj1fd366gl8v8wacg-kfourinline-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/khangman-14.12.1.tar.xz";
+    sha256 = "1574cdbq5lyq4hl84xwia5z15az4zzh6zvasxvaa5bz94cjkpyns";
+    name = "khangman-14.12.1.tar.xz";
+    store = "/nix/store/jyx0msd02v7iikj7czv3y8ckw79rahpa-khangman-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkeduvocdocument-14.12.0.tar.xz";
-    sha256 = "0gs16rz9p4awk2j8nashdqxcpd8cjqh54qfd608lv10pjcciq46n";
-    name = "libkeduvocdocument-14.12.0.tar.xz";
-    store = "/nix/store/dglf07qsv8ahyh3ba4pnfqyxhyrqjgvm-libkeduvocdocument-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/konsole-14.12.1.tar.xz";
+    sha256 = "0i7mccspglppz0sx2zqfn0861h6ibxkwrcscivqk7yxpq44nb58j";
+    name = "konsole-14.12.1.tar.xz";
+    store = "/nix/store/0wy6dhhq6gn6h58vi324yiqa2f5ni5py-konsole-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kopete-14.12.0.tar.xz";
-    sha256 = "1dfnqmvxvr80mcjsw4nhm4d9m2r7zsflwq5x20qnl041732ml8xj";
-    name = "kopete-14.12.0.tar.xz";
-    store = "/nix/store/4pvhpl6m2fbvln3ngk6szrn7l8qi108p-kopete-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/killbots-14.12.1.tar.xz";
+    sha256 = "0i006gjysfbf9wn0qgbv47fvx8z4v49ikcaqg9y83pl72shnsa1j";
+    name = "killbots-14.12.1.tar.xz";
+    store = "/nix/store/yg7gb0aidvcxh4i1z0ja8nvs23vhdf22-killbots-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kturtle-14.12.0.tar.xz";
-    sha256 = "00mrb48hcj90nh03rcdv2hc9c83n2maq3bk0d0blcdq5j4ajk0jf";
-    name = "kturtle-14.12.0.tar.xz";
-    store = "/nix/store/h1spdqnlway307642szcpd044hvvpmkp-kturtle-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kturtle-14.12.1.tar.xz";
+    sha256 = "0sn74w413xx5y3kh0fqf7f47pklz4v22nnv6x11kpkcyx1xmghh9";
+    name = "kturtle-14.12.1.tar.xz";
+    store = "/nix/store/s16w00cgm430r315d2v2a041hivc5a1q-kturtle-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kcolorchooser-14.12.0.tar.xz";
-    sha256 = "16r2znaqczvhis7nvn79m23dykhjs3rbz763sfdzk7g901sr4md4";
-    name = "kcolorchooser-14.12.0.tar.xz";
-    store = "/nix/store/ly01qs9baqm2k92hji7vi3mmk543y6rn-kcolorchooser-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kajongg-14.12.1.tar.xz";
+    sha256 = "0690jlsnj3s2l51nmx3an75q0m6xv0rssdmshrmbxgp2cqx5b455";
+    name = "kajongg-14.12.1.tar.xz";
+    store = "/nix/store/j2qlvd878dlxkaps9v61dw9k1n6nmh4p-kajongg-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kig-14.12.0.tar.xz";
-    sha256 = "0aqmfw7cv9njgdcdf1vljzicvblx27ps4ywxiarvhzm6pk794ssa";
-    name = "kig-14.12.0.tar.xz";
-    store = "/nix/store/hmbc2l6kqfmljx9lr5v71i19iwlrrfy2-kig-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/bomber-14.12.1.tar.xz";
+    sha256 = "0g4cb3jwva9saddf9m2j4k3y1gybh2bv8dxzfb1xqy5cv20qlrfc";
+    name = "bomber-14.12.1.tar.xz";
+    store = "/nix/store/8v0k2n5pkvv6wg3q957zqclasmsw2a7c-bomber-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kanagram-14.12.0.tar.xz";
-    sha256 = "0wnkhbi3x5556jailwx8s813ziizch2xn6myy2gwks1m2wbhqm37";
-    name = "kanagram-14.12.0.tar.xz";
-    store = "/nix/store/vd50x5f0ddwips4gcksiacardizds7k4-kanagram-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kruler-14.12.1.tar.xz";
+    sha256 = "0rag54kg5jzgj32fnf4xmawb0hnk52rhjf7i2y5f3156x3iraxxx";
+    name = "kruler-14.12.1.tar.xz";
+    store = "/nix/store/c61iqdbq71kb6wvnzfq7436hni8anrrn-kruler-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kbounce-14.12.0.tar.xz";
-    sha256 = "1wcgrchiqs0p02k8jk2h7qv70dg66mpr2rhr3m64llz105izlhn5";
-    name = "kbounce-14.12.0.tar.xz";
-    store = "/nix/store/min797121nfrm14p2abc6fwp3lr6rkkl-kbounce-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kmag-14.12.1.tar.xz";
+    sha256 = "1wlz3n3z9qcsqvs7rz3a76bh6rkrq0g9p797axcsfp7wzjfilj5c";
+    name = "kmag-14.12.1.tar.xz";
+    store = "/nix/store/r2c1gika9sw2m5i1mmj3b47n7g19715k-kmag-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/okteta-14.12.0.tar.xz";
-    sha256 = "0qs7f6f4d4i7jylkmyasy5fz836xg4i88xbkfsmd0fxdhyxz8plm";
-    name = "okteta-14.12.0.tar.xz";
-    store = "/nix/store/5hz4n2222j86h7clwgp6hjyk2qc315fh-okteta-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kwalletmanager-14.12.1.tar.xz";
+    sha256 = "16pd2iym8v9xxdmazn2i7vq61c9m805h9a7awy8wha8bfdinazvi";
+    name = "kwalletmanager-14.12.1.tar.xz";
+    store = "/nix/store/rqrykz2vvj59w1563dgcjpi8fmkwdnm5-kwalletmanager-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/khangman-14.12.0.tar.xz";
-    sha256 = "0v2gi81hsg21j5bsw4rvzas0yifswr52fsjy4apvr6kah255dpwb";
-    name = "khangman-14.12.0.tar.xz";
-    store = "/nix/store/v9si5rxn66647m1z64lxjv8m0jr8inqi-khangman-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/krfb-14.12.1.tar.xz";
+    sha256 = "15kxapi1mwjpbj995k8rxla0h1wwvhd406pbwkpak3a9szljsv72";
+    name = "krfb-14.12.1.tar.xz";
+    store = "/nix/store/x147kkpbjm9mmdbapxs040cvb8fci9ab-krfb-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kshisen-14.12.0.tar.xz";
-    sha256 = "07sqfb8d2amlvw1zs75jzir9hk59r9gs5a3v44f7sxq8llp80fiq";
-    name = "kshisen-14.12.0.tar.xz";
-    store = "/nix/store/5qlif5h65zhivzr2avqjznqw2l6vzgff-kshisen-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkcddb-14.12.1.tar.xz";
+    sha256 = "1vb8rmb1j0nh2dh8ch19v1qpdxhc4c0am7k11lld45kamg3az0gd";
+    name = "libkcddb-14.12.1.tar.xz";
+    store = "/nix/store/ar6s1pn0lfgs1iw6q5akr0l5dcrd1x2a-libkcddb-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkdcraw-14.12.0.tar.xz";
-    sha256 = "06asl5h5cllxbgimlf9y6jxlcgjfnfrqp1kv3waa7h9clcaf4nc5";
-    name = "libkdcraw-14.12.0.tar.xz";
-    store = "/nix/store/4ij5sfxp466klszw3b2xc48al2mjmpd1-libkdcraw-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/klettres-14.12.1.tar.xz";
+    sha256 = "1bj5s3js6v3641s2kgrl6a5bgr25g9lgbvsfzqrp0pil2nx1g6h1";
+    name = "klettres-14.12.1.tar.xz";
+    store = "/nix/store/dbf3r79p85w5v6jihmqndcb631kqpb7m-klettres-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/konsole-14.12.0.tar.xz";
-    sha256 = "0xj995s1ib600nis840bxyb3jnc85r3a8ragwbrzfjwfv7z1d82y";
-    name = "konsole-14.12.0.tar.xz";
-    store = "/nix/store/v18bchmlxdpigvim0qcqz6j760ml7gdh-konsole-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/klines-14.12.1.tar.xz";
+    sha256 = "1hxjqpc1z47dj1ryp116hdzkla4h1awnlmyzq7yjhki2viw32n3f";
+    name = "klines-14.12.1.tar.xz";
+    store = "/nix/store/xwj5di67f0swj1w0c2235vrbany8ffgn-klines-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/cervisia-14.12.0.tar.xz";
-    sha256 = "1hlwwxaf2slrwphny4vyvdy8b56hs30fs40k8rpdcz9cl3y4a3c9";
-    name = "cervisia-14.12.0.tar.xz";
-    store = "/nix/store/nbw36damdi79i3hn0lbdwrxjn6vdll1w-cervisia-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ksystemlog-14.12.1.tar.xz";
+    sha256 = "15a92f873vybp3m9icjshbqs8nl6xm4cl9ca3cghmdlcqrn7f92x";
+    name = "ksystemlog-14.12.1.tar.xz";
+    store = "/nix/store/aj1drn165rirvr5wjmqfnzsfknnb32gj-ksystemlog-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ark-14.12.0.tar.xz";
-    sha256 = "1y1lnxiswkbaf37wshbwsj5l7kac846q44xvzw9nvmdnbx5wzayr";
-    name = "ark-14.12.0.tar.xz";
-    store = "/nix/store/zm0axs0mp8944p16l15v2i21kd5v1q5l-ark-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/klickety-14.12.1.tar.xz";
+    sha256 = "071y9khz57mrw12dvwxhs03jn56j06hw38hcf8d4r4wksbwr3j87";
+    name = "klickety-14.12.1.tar.xz";
+    store = "/nix/store/y8p216blw2zrld7mj5c1ji9nwqhrbqsf-klickety-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kjumpingcube-14.12.0.tar.xz";
-    sha256 = "0gz7dwvbk6h8hv68qw0q50wnbiwr75ifjv0lr7h4nm4w7239flhp";
-    name = "kjumpingcube-14.12.0.tar.xz";
-    store = "/nix/store/y3x8dr2cm9sl59b14g7rh4l6cbnviy7m-kjumpingcube-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/lokalize-14.12.1.tar.xz";
+    sha256 = "1ala2pfqh0a0kqxiyfpp11rcn805g6gcn0m9qjbmdqhl9wviij9h";
+    name = "lokalize-14.12.1.tar.xz";
+    store = "/nix/store/5c1isv8y9s4k7153i5y41jdps6zsp8gl-lokalize-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/poxml-14.12.0.tar.xz";
-    sha256 = "0jwjg5s7smzjysj89aj8i299419jwyqymvxzmjy5pxc5qpsg7254";
-    name = "poxml-14.12.0.tar.xz";
-    store = "/nix/store/250gj1hmnmnn1flqj427k0xv520b1qky-poxml-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdegraphics-thumbnailers-14.12.1.tar.xz";
+    sha256 = "198m7iw621azbcp4abv3izq5p29yz9s2apr6ivxpp1iqzpz2x70g";
+    name = "kdegraphics-thumbnailers-14.12.1.tar.xz";
+    store = "/nix/store/d315k9787k4c5ww7zp0341cybnwwsy2j-kdegraphics-thumbnailers-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkcddb-14.12.0.tar.xz";
-    sha256 = "0b8yasvaslizfcha5vh0pvwq85aihpn5dxrdxja20ljs5c8x9gjj";
-    name = "libkcddb-14.12.0.tar.xz";
-    store = "/nix/store/lm9jra7l3kmlwpwkz30riayx83zx6kk0-libkcddb-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-base-artwork-14.12.1.tar.xz";
+    sha256 = "0zd298ii8a3lnfh6lxgw6nmf91kx3days1nqk5arilkbrf7b4952";
+    name = "kde-base-artwork-14.12.1.tar.xz";
+    store = "/nix/store/6v8hm7rgdvfkvakv1jfq3g7jk3zq7x3z-kde-base-artwork-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kreversi-14.12.0.tar.xz";
-    sha256 = "1m32vdcgwgpzx4iiihh1hmbddq5sp9kbswq6xwsrqx113dn2l0ar";
-    name = "kreversi-14.12.0.tar.xz";
-    store = "/nix/store/bpsas0ppwzqygjlnw2r5nqps8fy5y3zp-kreversi-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/artikulate-14.12.1.tar.xz";
+    sha256 = "021hyprapc6fjhls55yn69sndm13krfriwj1vmq5mvqxzr0aid2k";
+    name = "artikulate-14.12.1.tar.xz";
+    store = "/nix/store/xaibvsd6g0xnwpnayb0jxhah9hmb3xin-artikulate-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/juk-14.12.0.tar.xz";
-    sha256 = "1i62lkiw8mbsj4d3bgy7qr8f755s8fxnb3bhg89lgpj5b6llnkzn";
-    name = "juk-14.12.0.tar.xz";
-    store = "/nix/store/ppibzvpajb6qsxfizdwnyv0j09a06qbn-juk-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kaccessible-14.12.1.tar.xz";
+    sha256 = "0gp49jxkscdqd35xqmzhr17smiwyxgx8xbr7hkvbm10dzn9kx6x7";
+    name = "kaccessible-14.12.1.tar.xz";
+    store = "/nix/store/s6j8nymsygqkh4vfgkgqwcg6xigda53d-kaccessible-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/umbrello-14.12.0.tar.xz";
-    sha256 = "1lllrsbnnlmrncd6zcf7zrq9ld0z9knr3m5gjf9z1dcrfxlmhna1";
-    name = "umbrello-14.12.0.tar.xz";
-    store = "/nix/store/hj3pax9jsrmbkjclayh33hdrm87i0w15-umbrello-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/konquest-14.12.1.tar.xz";
+    sha256 = "006an4bpfsnzcpm086xjyryd1xlzw0yz2knbzkvsdf3jr9kpmnrr";
+    name = "konquest-14.12.1.tar.xz";
+    store = "/nix/store/wxk5v878fibdxxd9m9f6phyc99a56psc-konquest-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/parley-14.12.0.tar.xz";
-    sha256 = "0h2z67nrg2nk4vaawk46m79417d3nbd1zgh3m17317q46dd9w7sw";
-    name = "parley-14.12.0.tar.xz";
-    store = "/nix/store/6kal51w0anlz5insqphj6g9lfkjqsh7j-parley-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/superkaramba-14.12.1.tar.xz";
+    sha256 = "10dlnn4knlvkz38c98613x9px85a8dhlfwpp4231r3v5va03xszj";
+    name = "superkaramba-14.12.1.tar.xz";
+    store = "/nix/store/p3yhp4gg9pfbmnlb6jqk6xhaz2yllx9w-superkaramba-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kcharselect-14.12.0.tar.xz";
-    sha256 = "0732ihxgsarf0y3yinyxyi7gf87vqf95wi911jxv0v9wbqblni0x";
-    name = "kcharselect-14.12.0.tar.xz";
-    store = "/nix/store/mlx3g2lrsgibmj3m2bhl8y7i0lczxkdg-kcharselect-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdesdk-kioslaves-14.12.1.tar.xz";
+    sha256 = "06f8xxzldsqmch9acmfd95lr48rm94d6qll62bj5zi0bs5qjygbw";
+    name = "kdesdk-kioslaves-14.12.1.tar.xz";
+    store = "/nix/store/ga54jhkjav5i83vmir8j6l51d3gv1cs1-kdesdk-kioslaves-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kblackbox-14.12.0.tar.xz";
-    sha256 = "1ja4dn80087n5isg7mm37grf8hajwhyiidga35dkzhawwax1bqg5";
-    name = "kblackbox-14.12.0.tar.xz";
-    store = "/nix/store/1wvagvl8r3rm07vy89pvlwv8sfpf3g4f-kblackbox-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/cantor-14.12.1.tar.xz";
+    sha256 = "100yscp21w7amqmwzh4zsk7kmyn5pf3swlkwipz857wi3wajkm75";
+    name = "cantor-14.12.1.tar.xz";
+    store = "/nix/store/xhdgix591fkzqdzw0pch0vv8wk2kkhz5-cantor-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kcron-14.12.0.tar.xz";
-    sha256 = "1fsh4fsn6h0k1ix7yw4p4fi3ilpwngws1c3fndvadwlalrd8ghk5";
-    name = "kcron-14.12.0.tar.xz";
-    store = "/nix/store/yr2z8fvkvmfw8filmzjanvnq4c3rxdhf-kcron-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdegraphics-mobipocket-14.12.1.tar.xz";
+    sha256 = "0qa0bpfvgbq3x3wlgi1cp3v8xn1wayyjrc07ffdr63w1gfi10mg1";
+    name = "kdegraphics-mobipocket-14.12.1.tar.xz";
+    store = "/nix/store/pvk5701kz79m2bn13n45ffwy0zjng838-kdegraphics-mobipocket-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdiamond-14.12.0.tar.xz";
-    sha256 = "12pli6qq6pjmlrsswrj32rgdkkqv44yq26aw5v43sx0r4b8jf9rz";
-    name = "kdiamond-14.12.0.tar.xz";
-    store = "/nix/store/3m18qs6lgabzmjb80yx3mfs97n0ynyga-kdiamond-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-runtime-14.12.1.tar.xz";
+    sha256 = "0cy2dhxw2cvbgqrknb3iy97rip2dcd7nrq3pj649mpq9a3r3cg17";
+    name = "kde-runtime-14.12.1.tar.xz";
+    store = "/nix/store/yd2zzjmb762dkjbkhjxdsnbg38k53f65-kde-runtime-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kate-14.12.0.tar.xz";
-    sha256 = "0p7y6xa1svk8h1xpwi94mhy7v5b4mq5i7msf5wcjnvpbhvqqy9az";
-    name = "kate-14.12.0.tar.xz";
-    store = "/nix/store/hr0hj8g8bn905vi5sxmcyvzkwkmvzvcj-kate-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kiriki-14.12.1.tar.xz";
+    sha256 = "00j95hcyrnw2li2abkwqsd0dp8ph4wlqzy0d3gzfnkal19j2x2m2";
+    name = "kiriki-14.12.1.tar.xz";
+    store = "/nix/store/hxk0628k5s042wcxwd1v7vy951bsjqxp-kiriki-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkdegames-14.12.0.tar.xz";
-    sha256 = "02mh3xkli6pf1gpdb013riy76qz0gy6xzwxkx35v2wisrmq8waqq";
-    name = "libkdegames-14.12.0.tar.xz";
-    store = "/nix/store/wld34gq6ll05cyjwxcbdm1lcwih0wl76-libkdegames-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kwordquiz-14.12.1.tar.xz";
+    sha256 = "1c03ab89lnnin81lvq3mbcw2d10k3rjlk2fpplcbbnsryq35bivi";
+    name = "kwordquiz-14.12.1.tar.xz";
+    store = "/nix/store/6a5bi2hpxmry12zq6qkwk2hzlv5h7qkz-kwordquiz-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-baseapps-14.12.0.tar.xz";
-    sha256 = "0gnp2hr1bqq505cj1n1y29vag2zlr9fka2a514nvy7p4qdsjv5yi";
-    name = "kde-baseapps-14.12.0.tar.xz";
-    store = "/nix/store/g44vp3gngqwi5x7504j4yc71lvrvw78d-kde-baseapps-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kate-14.12.1.tar.xz";
+    sha256 = "0c3diy846drf5nihvhzhpsp8pl2kviyn6ian61myy2147smkany5";
+    name = "kate-14.12.1.tar.xz";
+    store = "/nix/store/ykssldwmik1x7njph3rmzh9d14n7f0mi-kate-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ksaneplugin-14.12.0.tar.xz";
-    sha256 = "0b0k9z84c7wwfmr9rq1yrjj28cymd2kkyrnyvj3mhpikg3d5k6zd";
-    name = "ksaneplugin-14.12.0.tar.xz";
-    store = "/nix/store/26dg7yybr9f6klz0prd7aw2rvn1hdi5m-ksaneplugin-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/parley-14.12.1.tar.xz";
+    sha256 = "0awzpa9bl1j9gzy3596dhpsg3pqbmmdh87n52z7cjyk8sw0ikk19";
+    name = "parley-14.12.1.tar.xz";
+    store = "/nix/store/3k84f0vl6l7l65hmbbdlfp2zg348kcmi-parley-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdenetwork-filesharing-14.12.0.tar.xz";
-    sha256 = "0w9mgj05kj58swqc7gnqqsfalnp00rxdwl3g7zxgz04az2wkhsr2";
-    name = "kdenetwork-filesharing-14.12.0.tar.xz";
-    store = "/nix/store/wqis9z4mcdkkjrncf3ycllbsbym5dyal-kdenetwork-filesharing-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkdegames-14.12.1.tar.xz";
+    sha256 = "0af15lbsjc7w5p3s3nxsb08cvyg7dncjmpw7z1vhgqykzmwpyp56";
+    name = "libkdegames-14.12.1.tar.xz";
+    store = "/nix/store/clfp83sn2pg1jr82j79szwkx0aysl9a3-libkdegames-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/pairs-14.12.0.tar.xz";
-    sha256 = "109cgwvbyydwpnsc5gbn5qbx1nrdzvp9hdq5hp0x73hq79cbh6yn";
-    name = "pairs-14.12.0.tar.xz";
-    store = "/nix/store/l4v2zq7vj4q6yzzwbha8p3bpwb9r2y62-pairs-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkcompactdisc-14.12.1.tar.xz";
+    sha256 = "10zpv05wmqs1lrby95d5bgvwiqcmkd3ndrdsr6cpayg2lw9nq86d";
+    name = "libkcompactdisc-14.12.1.tar.xz";
+    store = "/nix/store/ghjddljclnsn3z0rflrrxanbkzxn46m5-libkcompactdisc-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/picmi-14.12.0.tar.xz";
-    sha256 = "1p5b9ipy8a4hc1dqfv8i1zm177gm4lv9v22j7jd4wnbkrn84vj5k";
-    name = "picmi-14.12.0.tar.xz";
-    store = "/nix/store/lbfw07iwhf7m7ihj05rxnbaasywmasmj-picmi-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kmplot-14.12.1.tar.xz";
+    sha256 = "0p0iv3m2648vyr1imzwdfs73rc2q39nl8r7w31z5dhm65rq2zi27";
+    name = "kmplot-14.12.1.tar.xz";
+    store = "/nix/store/k78l2m24w71dbczia8bnwi3fhpqghj6b-kmplot-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kmahjongg-14.12.0.tar.xz";
-    sha256 = "0m2nhjh7ld1n8rj4a4mcmvs7g21x5sxvshwm0k9qavfgkwi3ifdz";
-    name = "kmahjongg-14.12.0.tar.xz";
-    store = "/nix/store/qq0x3r7wyinl7xh30wi10q8dib2dg9gn-kmahjongg-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kuser-14.12.1.tar.xz";
+    sha256 = "1zgik2i9z0n58m3fm8g0kgjm9aqa6v1f3331r8nrjir9vd9vr8g7";
+    name = "kuser-14.12.1.tar.xz";
+    store = "/nix/store/lpdpdbbbgfyib95cq1m1db5fdym6wjxz-kuser-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkexiv2-14.12.0.tar.xz";
-    sha256 = "0dlf30180k6h7ylg657dz8bwakprp0qfmj41nz5zqjz0id8y316p";
-    name = "libkexiv2-14.12.0.tar.xz";
-    store = "/nix/store/m8w7056i560sycg89vy8bpbmy1k5r3pm-libkexiv2-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kspaceduel-14.12.1.tar.xz";
+    sha256 = "1zihp0nc6gs4xymyykldjw22zrxm8qznjaya4z1fw07hwndijvia";
+    name = "kspaceduel-14.12.1.tar.xz";
+    store = "/nix/store/p1lzq3dbil7klabykd2995j65qwqfldd-kspaceduel-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kolf-14.12.0.tar.xz";
-    sha256 = "0lvfjkllhb8qr5903k112cbk8ymnj3145sll25khxk0pi7m6x9kh";
-    name = "kolf-14.12.0.tar.xz";
-    store = "/nix/store/94xn5mh9dq9kb0jhk3da6w9p82hz8z0l-kolf-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/gwenview-14.12.1.tar.xz";
+    sha256 = "04g3qkz1g27ph6ha1zrbqpr827vhx9n2nigr0dy95a61qw1m0jww";
+    name = "gwenview-14.12.1.tar.xz";
+    store = "/nix/store/agnpfa5vjjfq79j3x2nf3nfwvvxjl28i-gwenview-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-base-artwork-14.12.0.tar.xz";
-    sha256 = "0d91shwsfjj8zcg7b5m2aynj0rh5s4kzmsgq6iyjy0p9y37z9f0c";
-    name = "kde-base-artwork-14.12.0.tar.xz";
-    store = "/nix/store/m1ar4swz76jdycaa5a9s4p8ivc8xyshg-kde-base-artwork-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/oxygen-icons-14.12.1.tar.xz";
+    sha256 = "1z27id29s98h20dg27wr28w2qpb25ii1xsrgjk6r33nhj2y39jmg";
+    name = "oxygen-icons-14.12.1.tar.xz";
+    store = "/nix/store/wfnbykydc5zl9d678mpw7hpc1nscynmg-oxygen-icons-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ksquares-14.12.0.tar.xz";
-    sha256 = "1zsvx9lyjddmmma5jcqibsa12qc6i2wrvx7jw0v7x5csql3n6ydj";
-    name = "ksquares-14.12.0.tar.xz";
-    store = "/nix/store/r3kam2kaxy9m9p55rxmbb7dfcn2hmsqi-ksquares-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kppp-14.12.1.tar.xz";
+    sha256 = "0lvcanlskjgra2wn3k1j5jx9vy5k0g381ycg79fazkczsr8is5wf";
+    name = "kppp-14.12.1.tar.xz";
+    store = "/nix/store/q4fxwbxh1rl3icjzhcyij7wwbchc0xzn-kppp-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kget-14.12.0.tar.xz";
-    sha256 = "0ph9p0p0a082n9gqlk8qf2p0wbd6nrisx758jg1p8r6qgdkf5m2z";
-    name = "kget-14.12.0.tar.xz";
-    store = "/nix/store/k794d2wcf6ya97yjcw4hpbi4if4aacxw-kget-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kmouth-14.12.1.tar.xz";
+    sha256 = "0a3fhlgy8z84n83v59safl71v29px9783dndlqgh1dk8lmki7dmd";
+    name = "kmouth-14.12.1.tar.xz";
+    store = "/nix/store/9ny33z3srhnwz8p9fd7i6klmm9y9j08k-kmouth-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdegraphics-strigi-analyzer-14.12.0.tar.xz";
-    sha256 = "12bvvxjydjcl2gzvq1h6iw4s8nfxdm9gvmxhfs7sd75g696a170w";
-    name = "kdegraphics-strigi-analyzer-14.12.0.tar.xz";
-    store = "/nix/store/zyircc2il74mj9myjpvskglwcd8ik473-kdegraphics-strigi-analyzer-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kig-14.12.1.tar.xz";
+    sha256 = "0qs89kpms9ch2r9xj4scvjscn7b7bh5k1nxaln1z654mgp1rl4f8";
+    name = "kig-14.12.1.tar.xz";
+    store = "/nix/store/iwj5hwmm9p278b7yi510fh38710w96rr-kig-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kspaceduel-14.12.0.tar.xz";
-    sha256 = "0zzf8n0g1alk28dklw6k1m3adpr51iw2fplkkxfnxh62qz9i3zg8";
-    name = "kspaceduel-14.12.0.tar.xz";
-    store = "/nix/store/ac1afx1rxda84h7k69d46pysqlfa7578-kspaceduel-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkexiv2-14.12.1.tar.xz";
+    sha256 = "0qpfccasra3ffq5iz7dpxpzcyk13ywjdaz32n1wfsylfv158w9sg";
+    name = "libkexiv2-14.12.1.tar.xz";
+    store = "/nix/store/z8w5hn03zzpbpg7mjdmykylcbvhcd2ac-libkexiv2-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/filelight-14.12.0.tar.xz";
-    sha256 = "01dy0ybmfhr3wahnq1v5zj86msjwhgnnjqypf7z19p14sqyiimfc";
-    name = "filelight-14.12.0.tar.xz";
-    store = "/nix/store/yhls3vxpsm6j9viv6a1zgsrjzx6m0bsl-filelight-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kcron-14.12.1.tar.xz";
+    sha256 = "0czcxajsdx7xal9cvy9cd4drhvaivx68mhymj5k3n90cka7qda2x";
+    name = "kcron-14.12.1.tar.xz";
+    store = "/nix/store/ixgf55ccq4gyyazhnbrrrg1qhpgh048s-kcron-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/knavalbattle-14.12.0.tar.xz";
-    sha256 = "10b2r6anm8fmipihb194civsg4aj1sri2sxrzwpq1gy4fwgml9nd";
-    name = "knavalbattle-14.12.0.tar.xz";
-    store = "/nix/store/kyr5q9r177888666qsz54snlmqdd0s9v-knavalbattle-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ksnapshot-14.12.1.tar.xz";
+    sha256 = "02g48b3i7xglrgp1nxvpbsrq7kqg81s4mf6k9rhfn312n45g1arg";
+    name = "ksnapshot-14.12.1.tar.xz";
+    store = "/nix/store/vjc105v5nsibh4pfvrvsjck78f2645lx-ksnapshot-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/amor-14.12.0.tar.xz";
-    sha256 = "065700gx1dq3ifbxs7njqpxalbirx81na898fck8v95ckdb23lvw";
-    name = "amor-14.12.0.tar.xz";
-    store = "/nix/store/cgfijxbzkqk1plg222wkrzlbasj8vahj-amor-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/marble-14.12.1.tar.xz";
+    sha256 = "13plghz8d5a8gdkq3nr7m0bvp2p0smqnj987bmsi1cldvliwiijl";
+    name = "marble-14.12.1.tar.xz";
+    store = "/nix/store/543lrxwg6zz77yz58ihn3dvf9rhy3xzg-marble-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kqtquickcharts-14.12.0.tar.xz";
-    sha256 = "0bl9n67dpx42ykwb9r6bmb9x80kbrjj8s51c3yj6hnbb8y5x31xm";
-    name = "kqtquickcharts-14.12.0.tar.xz";
-    store = "/nix/store/rlq33mvz4qi8v218ybasrnk4r1hp130v-kqtquickcharts-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kpat-14.12.1.tar.xz";
+    sha256 = "02bh34553r7k0vf7sb5nsr6zgmh1xfgyjfyfc22yvknpmz2zz8wb";
+    name = "kpat-14.12.1.tar.xz";
+    store = "/nix/store/2ssmxyy2vhlipyrh6cs5qgms20cicmhy-kpat-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/blinken-14.12.0.tar.xz";
-    sha256 = "1xbz6h2yhryknff5gi4ygm0c14sq5594p6y6anh3vfcr41f2rp64";
-    name = "blinken-14.12.0.tar.xz";
-    store = "/nix/store/kkmzi0dzvl6bkma0abgzwdh24cf0s24k-blinken-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/poxml-14.12.1.tar.xz";
+    sha256 = "1r0iqqszmqmjnkq41xv87sc601fm8s94ga9pn37alni7f7qddfrs";
+    name = "poxml-14.12.1.tar.xz";
+    store = "/nix/store/n8504ljfha2rq1r0lrpz0gyyh59rpjln-poxml-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kgamma-14.12.0.tar.xz";
-    sha256 = "05i3kk4rcp2d2z09n4dy91j1c42qi2bfrr6mjgl8m58mr2wdjn9j";
-    name = "kgamma-14.12.0.tar.xz";
-    store = "/nix/store/vzkjk8jk8w2vpl8w64bcn67dd8c1ikh1-kgamma-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/umbrello-14.12.1.tar.xz";
+    sha256 = "0kr60kdfg2pl049n4rkksfs6160jijxdwymx60gj44h8w2dxrx6c";
+    name = "umbrello-14.12.1.tar.xz";
+    store = "/nix/store/m7ia6872rxwbpx88zidqanf1wqni1az6-umbrello-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kmines-14.12.0.tar.xz";
-    sha256 = "034xr5y5szjwl1k99a8b801k50l5p18dyqrriayhrh00r1n9xmy3";
-    name = "kmines-14.12.0.tar.xz";
-    store = "/nix/store/s23w0f318gvyg46xj0zrz1d18zvs1ikq-kmines-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/krdc-14.12.1.tar.xz";
+    sha256 = "0jqq60spxb64m9y37q2wd7w1z3h0c0hcjvd6wi694v0zhblg5622";
+    name = "krdc-14.12.1.tar.xz";
+    store = "/nix/store/qlj342akja4fh4yp2fib4v4bm3kn2bmg-krdc-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/killbots-14.12.0.tar.xz";
-    sha256 = "1px230dkc3a0gj9qr18sfqg3px8wpb7ms09pxzplr7sn7aqlnca6";
-    name = "killbots-14.12.0.tar.xz";
-    store = "/nix/store/ml61p6klq0g6gg0acqd0gjf5930kj4v5-killbots-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ktimer-14.12.1.tar.xz";
+    sha256 = "1p4y1kx3w6rqwjnhpjx17246w8gp7l8q2212x7khs8karnfyvxh2";
+    name = "ktimer-14.12.1.tar.xz";
+    store = "/nix/store/39r333hqffzycjszw3wbash4p8cs4vrc-ktimer-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/superkaramba-14.12.0.tar.xz";
-    sha256 = "0bfzinw7h54smkk043xg7riljrk35im6ys8wqc6ixras2l82g377";
-    name = "superkaramba-14.12.0.tar.xz";
-    store = "/nix/store/m693mrzxmmp60y34q15f9km30427fja7-superkaramba-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kremotecontrol-14.12.1.tar.xz";
+    sha256 = "0rvf73bj6l7cgbjcpn2bgy00zpdw4sj5zcchgl42xldl75zzr6mc";
+    name = "kremotecontrol-14.12.1.tar.xz";
+    store = "/nix/store/p9al8bnc7cy61ccnbmw5vzbvg36rq3yl-kremotecontrol-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ksirk-14.12.0.tar.xz";
-    sha256 = "0xyn1gk97f6pg134vqrwshvxibq21k65qwzxkhgqqpyj6hn7c1kc";
-    name = "ksirk-14.12.0.tar.xz";
-    store = "/nix/store/5qmrdmwrkfapri5xcw1nlk5byh35mxy3-ksirk-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-dev-utils-14.12.1.tar.xz";
+    sha256 = "1wpiarm8h4y5yjrdrxkmndps06h08vql70n63aai8crdvgwixdqy";
+    name = "kde-dev-utils-14.12.1.tar.xz";
+    store = "/nix/store/qsdvwqqp7pwbh2vdi5p3w56snysf94f8-kde-dev-utils-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kuser-14.12.0.tar.xz";
-    sha256 = "01x719fmk9zqprr7y0jc48qp3qiqriyy99s9yy57sn4sivs9wxj1";
-    name = "kuser-14.12.0.tar.xz";
-    store = "/nix/store/v0g00h0q4yxnaa3iji5bzd1ml039j3ka-kuser-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/knavalbattle-14.12.1.tar.xz";
+    sha256 = "1jd4b2kmlknh1xz055xysasfs90810m8sg4iwyzqv2j5kj8i4x4l";
+    name = "knavalbattle-14.12.1.tar.xz";
+    store = "/nix/store/6ic12j8bm99jckl82p347717mrhl5v6r-knavalbattle-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kcalc-14.12.0.tar.xz";
-    sha256 = "1cig5gfb17y22vjccsmhjczqf2ki7c84hlqkk3m36nwr24r4xhnf";
-    name = "kcalc-14.12.0.tar.xz";
-    store = "/nix/store/rbj8x2zi84w7qzbq8c9l5l8px81d3i8r-kcalc-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libksane-14.12.1.tar.xz";
+    sha256 = "0a4hp2d0h26nkggmkiswywlw0aj5wkk8c6s9wy2h7m7qcmyq4gk0";
+    name = "libksane-14.12.1.tar.xz";
+    store = "/nix/store/72jv9b0id1ql2pbz8vdcm77n7s7br3vk-libksane-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kigo-14.12.0.tar.xz";
-    sha256 = "0vdqhipi3wi781rxh5h8wa60kk9ivlfmhj24gh92ia6vb3nfsmq0";
-    name = "kigo-14.12.0.tar.xz";
-    store = "/nix/store/k483l4z8vkwvr2cd2wsjx0avp262fp77-kigo-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkdcraw-14.12.1.tar.xz";
+    sha256 = "0svalln7g862d6f5k76vdggqc1h1x9gagm6v56yzr9dypz81y40m";
+    name = "libkdcraw-14.12.1.tar.xz";
+    store = "/nix/store/j4y0bpk9zir6270cmxmfxn10bphgbdw8-libkdcraw-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kppp-14.12.0.tar.xz";
-    sha256 = "0mwy55hsdah3ycnim5hcvv72vcsynk0r8ic947avlf022kc1p4wp";
-    name = "kppp-14.12.0.tar.xz";
-    store = "/nix/store/i5qkrs5dz5ab8lc6bly8yl51zn3mysqb-kppp-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/blinken-14.12.1.tar.xz";
+    sha256 = "1fvgq57qhx305qxmhzm628p283dyk9nnp33q5vgcxxfw726mi5pq";
+    name = "blinken-14.12.1.tar.xz";
+    store = "/nix/store/xl2fn6zcfr99ir7l10y8dd79ns4msgyp-blinken-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/palapeli-14.12.0.tar.xz";
-    sha256 = "0vyqrdnh40wp45sw05f17ism5h04003rs19wddq6gyvffcy068ma";
-    name = "palapeli-14.12.0.tar.xz";
-    store = "/nix/store/qqqy0myyy7f4941pr4niinj9b3nxpr76-palapeli-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/step-14.12.1.tar.xz";
+    sha256 = "15wlgig9b932ck1hwdld0q8nh74rh820wj4nc6ifys83wv43jnzh";
+    name = "step-14.12.1.tar.xz";
+    store = "/nix/store/1v6hadh7m1i58hc62c6z2qs2ycsi02rw-step-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kgoldrunner-14.12.0.tar.xz";
-    sha256 = "0sz6c7qfm8g2a69mz4dg0zkjxlxjq001kpdbpfb7gsgjrb1d82qv";
-    name = "kgoldrunner-14.12.0.tar.xz";
-    store = "/nix/store/hwhpq1gdpwa95lz1734y4w84ajnzj12r-kgoldrunner-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdegraphics-strigi-analyzer-14.12.1.tar.xz";
+    sha256 = "03lajpwia7fmlnr9l0g44knwghz8b2i70i659nkvypw6qd89cccr";
+    name = "kdegraphics-strigi-analyzer-14.12.1.tar.xz";
+    store = "/nix/store/0invqcgsx7scwmihagccpgdfq3aa52w8-kdegraphics-strigi-analyzer-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/audiocd-kio-14.12.0.tar.xz";
-    sha256 = "1s41hvzkbyan34ayrnzrc5bb1xwngdq2l32ggr2i3pc2b6zlwssi";
-    name = "audiocd-kio-14.12.0.tar.xz";
-    store = "/nix/store/vh15h21qixvkg53wxjia11rpsi0r2cys-audiocd-kio-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-baseapps-14.12.1.tar.xz";
+    sha256 = "0l31842mmriirkcqsdmj7s31yjwr5im8di7z7dfjgjqy0j1q1jzc";
+    name = "kde-baseapps-14.12.1.tar.xz";
+    store = "/nix/store/rjsmd2babmjdbwvr5n5gv1f9wcag4iln-kde-baseapps-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/gwenview-14.12.0.tar.xz";
-    sha256 = "12fql4nhj81fkjbsgyaaayihzxxqb8pc6d9b7qfaix5n32i1rws1";
-    name = "gwenview-14.12.0.tar.xz";
-    store = "/nix/store/p7d3w7yp58f3i328nj4m7kzi0w8m38k4-gwenview-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-dev-scripts-14.12.1.tar.xz";
+    sha256 = "0g3i26vm3n2jc69mpwy94b60ff9c6fsr4yrl1h4f3408f4g4sjj4";
+    name = "kde-dev-scripts-14.12.1.tar.xz";
+    store = "/nix/store/h2hcdrv66b95ajbj5wrz1aspq4fr85pd-kde-dev-scripts-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/lskat-14.12.0.tar.xz";
-    sha256 = "1k9w7227c87cvgy33kxl26mb7c8xwn890app6n40blc3b0j26jvw";
-    name = "lskat-14.12.0.tar.xz";
-    store = "/nix/store/62ga8hs02w050j0nfbckyd6kcsib32d5-lskat-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kollision-14.12.1.tar.xz";
+    sha256 = "1l2c34l95kj4f8y156yirc35vfb2yblnkkjq1bfkmiavsb6vzhd5";
+    name = "kollision-14.12.1.tar.xz";
+    store = "/nix/store/8kf7fxqm2avmamkdidsglx7rvl30cj1n-kollision-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/klickety-14.12.0.tar.xz";
-    sha256 = "1iah5y0fb8rdaxq9xvis57mlfgzxya8fbwlbhk9lrasi2h16j29b";
-    name = "klickety-14.12.0.tar.xz";
-    store = "/nix/store/pfipinpqvm4ly5ha6drpj2lfcbffyxm0-klickety-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kgoldrunner-14.12.1.tar.xz";
+    sha256 = "0sgr2034mr5gmmg81qp9sqjw2sn2cgdw8bl9dq2iid43czih5zbw";
+    name = "kgoldrunner-14.12.1.tar.xz";
+    store = "/nix/store/82jk65vx3xpg2ydn3fzg6v2w07xgihhc-kgoldrunner-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kiriki-14.12.0.tar.xz";
-    sha256 = "11hci4ga1y0sbv7xcw1xrvqblvinxm3svnziapjslpqc9mi3r3gc";
-    name = "kiriki-14.12.0.tar.xz";
-    store = "/nix/store/cr5x0cdfrnfhp6dwkz3i3102q54ki104-kiriki-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kolf-14.12.1.tar.xz";
+    sha256 = "0arxis9q9qzbv35qq52pl4j5xzqhdwypjhxwdiqammqksdnln8lw";
+    name = "kolf-14.12.1.tar.xz";
+    store = "/nix/store/y7m9zzkm4wz23myj568sdjpn86f6m4iy-kolf-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kruler-14.12.0.tar.xz";
-    sha256 = "13dnyr9i7gg5vl5yf69rnni2pbjqblvvgkm4km3lslj3as5gjsqr";
-    name = "kruler-14.12.0.tar.xz";
-    store = "/nix/store/x2wzygm8fayrc3j9npnkwz6bdwcn0pxl-kruler-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/okular-14.12.1.tar.xz";
+    sha256 = "1my3d91lm6wz8gh9g7pw4rrdxkc22vr9v02b22qqvxb2z8mdq5cb";
+    name = "okular-14.12.1.tar.xz";
+    store = "/nix/store/8ipl9g3hgm04x1xpvyy8ahlbvjq6birx-okular-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdeartwork-14.12.0.tar.xz";
-    sha256 = "1p5xc8ix00zgra704qdamdhjwfng108miy7n4w9mnjrzic6jdyqc";
-    name = "kdeartwork-14.12.0.tar.xz";
-    store = "/nix/store/zcwg1adyqfkr3yl9rgsqp5n4gb8gdf9d-kdeartwork-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkmahjongg-14.12.1.tar.xz";
+    sha256 = "00s4akfgr33n1bg2bds1fxccnig9hybm95qq95ii6ky4jyjc6b78";
+    name = "libkmahjongg-14.12.1.tar.xz";
+    store = "/nix/store/jl34m0f1m497dpwnmmw2svy9ig9x7x5q-libkmahjongg-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/krdc-14.12.0.tar.xz";
-    sha256 = "1nxx1b9s7r6f0cdbfqhaw6aw7vv0kjiwiprms877ajz25yfpy00c";
-    name = "krdc-14.12.0.tar.xz";
-    store = "/nix/store/9xqhfpyzfqz1n2lp1b7vki4cyrdhbkyh-krdc-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kbreakout-14.12.1.tar.xz";
+    sha256 = "1cvqjch9ymjii7xmlg1clscbv6245m5bnf77dxz6nkzsrcy4khbx";
+    name = "kbreakout-14.12.1.tar.xz";
+    store = "/nix/store/ab28gj1xwh9calkkf87xqnh84x8cjq08-kbreakout-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdeedu-data-14.12.0.tar.xz";
-    sha256 = "06g9snvrq1b9cwc3q59bd52h7l8ab6ghbm9shqmndw65j16h9sv4";
-    name = "kdeedu-data-14.12.0.tar.xz";
-    store = "/nix/store/xb31snx1648jlc6hpkbb2zap4mgp609m-kdeedu-data-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kgpg-14.12.1.tar.xz";
+    sha256 = "0cfhmlp200dbhdkckf7xvfbfsz985zw7vp6vin4w378dzyw55lmb";
+    name = "kgpg-14.12.1.tar.xz";
+    store = "/nix/store/8bfm6nbnd3clpdy108yab44vv7552c1i-kgpg-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdenetwork-strigi-analyzers-14.12.0.tar.xz";
-    sha256 = "061w9iwiwxadsclhq26hnxrjk3dpcqmnpd8lvdblw64w53smqirp";
-    name = "kdenetwork-strigi-analyzers-14.12.0.tar.xz";
-    store = "/nix/store/80bisc2haimf8bz3z1gp3jw3x8205sin-kdenetwork-strigi-analyzers-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kscd-14.12.1.tar.xz";
+    sha256 = "0ag9i649ah627b5xsacvz1q05pijfrbwrg34bpcc61px9zsgk18l";
+    name = "kscd-14.12.1.tar.xz";
+    store = "/nix/store/lfsycaw8n7kjsbnkga24cfqmpr0rpff8-kscd-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/lokalize-14.12.0.tar.xz";
-    sha256 = "08mrjhmfbmddf4giawzggayii5xmfbfzlwd8zyr5ilj3ygi09155";
-    name = "lokalize-14.12.0.tar.xz";
-    store = "/nix/store/kdsf25y150iqgcn3ckssy93phnwhsqa5-lokalize-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kcalc-14.12.1.tar.xz";
+    sha256 = "0qsfllwhn1gd675k5fxbfcfflnn86cbh3nzn70bc2lmxmwrlzbj2";
+    name = "kcalc-14.12.1.tar.xz";
+    store = "/nix/store/5avv44x780sz0v874cl781k7camn6xcj-kcalc-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ksnapshot-14.12.0.tar.xz";
-    sha256 = "0bsvcv8k6vk9j9521s2jirlm430afyqwhbidla50aqjmvxq6ghxm";
-    name = "ksnapshot-14.12.0.tar.xz";
-    store = "/nix/store/bacyljqjajjwdlaggmspmrns5rfxfm7q-ksnapshot-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kfourinline-14.12.1.tar.xz";
+    sha256 = "0mhykajapvbcrasadyjjjz7sps3vmmw1hhijfjbswkb62ikmwc6k";
+    name = "kfourinline-14.12.1.tar.xz";
+    store = "/nix/store/qbgn1hkh15gv93wbrfg2bh14zsfgxfva-kfourinline-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkcompactdisc-14.12.0.tar.xz";
-    sha256 = "0zjdgr31xabpk80hq9pl1rb0zp10zfnx03yhg5mnh7f90isdpmbr";
-    name = "libkcompactdisc-14.12.0.tar.xz";
-    store = "/nix/store/62g5y1y6ldypvh2yvi0k1m94xgkgqnml-libkcompactdisc-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/picmi-14.12.1.tar.xz";
+    sha256 = "0nrg4qza4h99k59w92v3qy68xlkdslqrlqi62fg94i88rl9l6ypq";
+    name = "picmi-14.12.1.tar.xz";
+    store = "/nix/store/s1m8hz32vjf2v38p2rkznrx4mgn6rzr3-picmi-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ffmpegthumbs-14.12.0.tar.xz";
-    sha256 = "0wis7w7cl7k23fsabl2mwwrf8dkggxpsqik99gz0dvkvharnjq3s";
-    name = "ffmpegthumbs-14.12.0.tar.xz";
-    store = "/nix/store/1bw5sg9dar3bxcww8vkrw5in8yhvwqrp-ffmpegthumbs-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdewebdev-14.12.1.tar.xz";
+    sha256 = "0iv2r5vxkk8bg8p2zpq2dqnq0vvwhmjls0gdg30gyc4w04a7jcqr";
+    name = "kdewebdev-14.12.1.tar.xz";
+    store = "/nix/store/9mqr7imp19hgjl7bn5sbp2d3xmgrr3p1-kdewebdev-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkface-14.12.0.tar.xz";
-    sha256 = "1y9iy5zj27f2prdlls872sj7k85q7g4hh521zzvdb55ajk9yngvq";
-    name = "libkface-14.12.0.tar.xz";
-    store = "/nix/store/vj3ff3a6910m41kais4a2m3inbf3y0ki-libkface-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kmines-14.12.1.tar.xz";
+    sha256 = "13f070kh0rfs5pmw3lnlwxwvx2ph2q8n1vm9lvr6kw1ablngiacm";
+    name = "kmines-14.12.1.tar.xz";
+    store = "/nix/store/nx62f1snc9d786yi1vsh0vzixkgrv9gr-kmines-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kpat-14.12.0.tar.xz";
-    sha256 = "1n5124w8nnbdy42f5dvd1pbnxjzbh7k4ilkjbdavxnh5mmba7zkz";
-    name = "kpat-14.12.0.tar.xz";
-    store = "/nix/store/lsfp9fqr4x2hz15gj5nss9r9cl04f07j-kpat-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/filelight-14.12.1.tar.xz";
+    sha256 = "1dzcgric6rxhxhi84lgbsmkfk6s6b96px8019njnp744jys2ikv8";
+    name = "filelight-14.12.1.tar.xz";
+    store = "/nix/store/syf2l3yk3wga82cyak82janjsjhgvbd5-filelight-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/klettres-14.12.0.tar.xz";
-    sha256 = "1kkfcy58mzdy9i9wm8ymgi4b7dj8afx84igy02gia5rfvm0y219r";
-    name = "klettres-14.12.0.tar.xz";
-    store = "/nix/store/wh8r58cx6lz711w8q45gfny61azp3mza-klettres-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/amor-14.12.1.tar.xz";
+    sha256 = "0p0fgp3j6x1f83kxdvmkcy4ladhg206m261fbpa92zyxp2ylnl0a";
+    name = "amor-14.12.1.tar.xz";
+    store = "/nix/store/5nkk3cqvi177qd3mq0n687r5swcrixfd-amor-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkipi-14.12.0.tar.xz";
-    sha256 = "092jwkv4y8g6vkdw4ipk1r3q4jsajlpkypsnkayv7nc9ilzpfklw";
-    name = "libkipi-14.12.0.tar.xz";
-    store = "/nix/store/f5jfn3zysxg6ldm3llr3kf0cr2brrmpr-libkipi-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdiamond-14.12.1.tar.xz";
+    sha256 = "12frpi62f4w86ygxa68dvx1nj8n7w7lsgizfdyc6lix6l5vfzn7x";
+    name = "kdiamond-14.12.1.tar.xz";
+    store = "/nix/store/6pbb85yp6xhd3x5w0a5ql6ms10yj1pj3-kdiamond-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kapptemplate-14.12.0.tar.xz";
-    sha256 = "0cl6lj9b6mnww7wg71fyhmhnmigsjpxn495jp4ykpgr3vpmjq14x";
-    name = "kapptemplate-14.12.0.tar.xz";
-    store = "/nix/store/5a776jc8mppjdmdippjpb0qrnp59bhpx-kapptemplate-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kteatime-14.12.1.tar.xz";
+    sha256 = "0my0fjiblkkfy2148axc7gp1nsx5lr2y8zn6d2labai2f6dy1bpf";
+    name = "kteatime-14.12.1.tar.xz";
+    store = "/nix/store/89l402jmb83ji7xvkz82kz024l012yaz-kteatime-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/knetwalk-14.12.0.tar.xz";
-    sha256 = "0f2nvpqw87ylq7r46f4dqzzw8isasdfhw62p4fglfm557vhbsqb0";
-    name = "knetwalk-14.12.0.tar.xz";
-    store = "/nix/store/mkdhmb1z6x6b3ibpr2zqh1z783g6wy18-knetwalk-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/juk-14.12.1.tar.xz";
+    sha256 = "0wzjrk5w5y0f6bc98pr7xni1j8krdyjsk3agcwkhb4d4c0aa5gka";
+    name = "juk-14.12.1.tar.xz";
+    store = "/nix/store/gjxwckkx3mikzkpxs7vzk830nj42fj6q-juk-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-dev-utils-14.12.0.tar.xz";
-    sha256 = "0sjg4nchc1rzmwr52spa2m93vpm9d1b37s9d2qbgi8yqpabvm68r";
-    name = "kde-dev-utils-14.12.0.tar.xz";
-    store = "/nix/store/dpmyxjaqpv40yipxv9ikx74pwwlc3n1l-kde-dev-utils-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/mplayerthumbs-14.12.1.tar.xz";
+    sha256 = "0z9iw1syv61y4fb4dlr9n8w78ri7wpznys5bd5sn0hxbkwnavs6b";
+    name = "mplayerthumbs-14.12.1.tar.xz";
+    store = "/nix/store/kdk1frzcpvc11ln0vamc6m0m7h1xfnj5-mplayerthumbs-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/katomic-14.12.0.tar.xz";
-    sha256 = "1wxskx6wrwhf7fvi1jxq6d5p2lq4q9518wljv6qw4pjycyrdjn32";
-    name = "katomic-14.12.0.tar.xz";
-    store = "/nix/store/cp4v2njha836qdh32fg11c5m6w980fkb-katomic-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kget-14.12.1.tar.xz";
+    sha256 = "1jr15bcc09pypihva7pjsq6rlj0kqqhqvprxdggmwa7fnyyjxrg4";
+    name = "kget-14.12.1.tar.xz";
+    store = "/nix/store/v34rq3l61yyxsml99xp18adg85ki53r1-kget-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kwordquiz-14.12.0.tar.xz";
-    sha256 = "1njy2y2n4gddsxj247ban6dqa42gkvblj39ib3xh65vi0fxllvbc";
-    name = "kwordquiz-14.12.0.tar.xz";
-    store = "/nix/store/3ck6hx9skf371gbbaqklcgji0pxw2s1h-kwordquiz-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkface-14.12.1.tar.xz";
+    sha256 = "198z0n286qnngrln24s1dfghkddz5zy7qr8af0jkywxdj3j2ks3a";
+    name = "libkface-14.12.1.tar.xz";
+    store = "/nix/store/8l4frnslphg2rbpmaikwi0j7w4hfw56r-libkface-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kteatime-14.12.0.tar.xz";
-    sha256 = "16xljyaxxgmyrbafyfxqx4r7zxxs119l5imik6n11n2nfyls3iz4";
-    name = "kteatime-14.12.0.tar.xz";
-    store = "/nix/store/bn6fc7lhhga9zsx9kc0zv7niw1mfyz14-kteatime-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kcolorchooser-14.12.1.tar.xz";
+    sha256 = "1yw1cxg2caddncnhqyck1fh7g43svgcb8pb15wp5rz7qqs0p65mf";
+    name = "kcolorchooser-14.12.1.tar.xz";
+    store = "/nix/store/ygwdm76ijc39y3blkfl7s6g21328dk1p-kcolorchooser-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdewebdev-14.12.0.tar.xz";
-    sha256 = "1ac77g95p5swfnmbawgr53kk9npmz4rggzszpkxvb3ksyvs7phnn";
-    name = "kdewebdev-14.12.0.tar.xz";
-    store = "/nix/store/xgq4jw94rdc2bb1qsl0pnfim2y7nji1n-kdewebdev-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/dragon-14.12.1.tar.xz";
+    sha256 = "0wqmjb7zl883mcmx4x8ss0x64r79wrphfxkyva6sifcy596y2wxh";
+    name = "dragon-14.12.1.tar.xz";
+    store = "/nix/store/2iwy70md4cqg461x92sbxwbfzmj4y1xz-dragon-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kaccessible-14.12.0.tar.xz";
-    sha256 = "1wvvsca17abzkqpl7mkki236n03g6szkr57gp72liwj71qcbyxwk";
-    name = "kaccessible-14.12.0.tar.xz";
-    store = "/nix/store/ll1dyhq2a6b4m68qxk2nj5cwa6ddv4zb-kaccessible-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kjumpingcube-14.12.1.tar.xz";
+    sha256 = "1h7nypr5b8b5az7c2gszihlhq9k2dn92cabjmif9rlkrvl6nahcy";
+    name = "kjumpingcube-14.12.1.tar.xz";
+    store = "/nix/store/5n1arbyl0fjp5b5xdlgyha4nwpxbczyz-kjumpingcube-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kstars-14.12.0.tar.xz";
-    sha256 = "078bcdpmk7phy5yn0zl9xrsb29w07dh6vjkwgigh41i2267l92sf";
-    name = "kstars-14.12.0.tar.xz";
-    store = "/nix/store/k0s4xsgfpg9yzlpisfvk5l6mas6x61yv-kstars-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kapptemplate-14.12.1.tar.xz";
+    sha256 = "00df6ckfaglnnxizzqmci10h8hiqjv0fgi8xb3x4d3aszb049k1y";
+    name = "kapptemplate-14.12.1.tar.xz";
+    store = "/nix/store/fxh9hhx7z5bv151xrxw26h91pz09lw9z-kapptemplate-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kiten-14.12.0.tar.xz";
-    sha256 = "0arb3qvfhhncxzmyiikbrify6yppsmzz9l1xrbgwb6lydvjzlhg8";
-    name = "kiten-14.12.0.tar.xz";
-    store = "/nix/store/2ny83fy7g7fybvqy3wpv51a9hhcbzb62-kiten-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ksquares-14.12.1.tar.xz";
+    sha256 = "0b1av02srxfd9ji51f2pcb5phmlqdz2lzik1n97yzn6f0xh19h9y";
+    name = "ksquares-14.12.1.tar.xz";
+    store = "/nix/store/16zwzi9y1215imff1phggjza00j9y4br-ksquares-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libksane-14.12.0.tar.xz";
-    sha256 = "08i6zbb5l0pnpdcnx7mph19lvhjc962qkd3xp24ihn42nxkhqj1k";
-    name = "libksane-14.12.0.tar.xz";
-    store = "/nix/store/yxycmxczfq0ssbnv9pwxrxv4amnbxkw5-libksane-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/bovo-14.12.1.tar.xz";
+    sha256 = "08in3ppksxp7zdgrv5lvjxzlvc6srfjcicagqbj2r8nrfmngjlim";
+    name = "bovo-14.12.1.tar.xz";
+    store = "/nix/store/gfficdhz1w80xmvn9842jx1fwpd81lqi-bovo-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/jovie-14.12.0.tar.xz";
-    sha256 = "11r65qvqz66nnybz9gpmmcmiwykjdyva1xg4ainhsgbfg5drnmp2";
-    name = "jovie-14.12.0.tar.xz";
-    store = "/nix/store/7flxbcbd9747j44fmlch7xzjnqix1hg5-jovie-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ksaneplugin-14.12.1.tar.xz";
+    sha256 = "00bsd58kfvhp36rbwsmbk3yqjx8gca3r42q5z3fvd0jpf7y8xxip";
+    name = "ksaneplugin-14.12.1.tar.xz";
+    store = "/nix/store/pafvmq1gg81mjpwyf388k311qwf7pgcj-ksaneplugin-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kollision-14.12.0.tar.xz";
-    sha256 = "0sfz89jwb67vvhqvz0i00wvi91npnabgp9xrm047xzrfw1ga4c6d";
-    name = "kollision-14.12.0.tar.xz";
-    store = "/nix/store/5jzp3f8rs2l15n3kgcnxv7hs2d0b7fvm-kollision-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/rocs-14.12.1.tar.xz";
+    sha256 = "033irmbjs6d8q7zdvz7vzx61d0gmgxb96cypwlwjmww1czgy9zcg";
+    name = "rocs-14.12.1.tar.xz";
+    store = "/nix/store/n25f8hphjdbwbk9z488i4bjmfai5vzsx-rocs-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdf-14.12.0.tar.xz";
-    sha256 = "14czb85fppa7bjrskfzb4wmci9srd1dj9knmavq24zp3j17v88j7";
-    name = "kdf-14.12.0.tar.xz";
-    store = "/nix/store/d4alfw64m6n1xyqya7spsir5n7x5zi9p-kdf-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kompare-14.12.1.tar.xz";
+    sha256 = "1js49gfffbv6nplr907dkcq3j6xi6h1276n0fbkpd7y31cca6mi7";
+    name = "kompare-14.12.1.tar.xz";
+    store = "/nix/store/ikirdy65sp1w2w38p28nkzic0zhw5iyp-kompare-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/rocs-14.12.0.tar.xz";
-    sha256 = "0j6bf0nrwk3v0v4q0xxz59qcrzjgjscksv2mc8817381ard9hl3f";
-    name = "rocs-14.12.0.tar.xz";
-    store = "/nix/store/6l614i7rz4b5fnfk2s7cq9xhn0xllgjm-rocs-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kalzium-14.12.1.tar.xz";
+    sha256 = "180qq9h046hax0jl13iy9mzbzhn66y41p8cj5447qgrnjbdk5qa8";
+    name = "kalzium-14.12.1.tar.xz";
+    store = "/nix/store/4zh8mah5lsisbnv07nas6wqv6xvsqzy4-kalzium-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kmouth-14.12.0.tar.xz";
-    sha256 = "1qz2408mmfs1rfgfdplih7v98k7rh763fzh9aagrr7xws93qx932";
-    name = "kmouth-14.12.0.tar.xz";
-    store = "/nix/store/qxwpbjq07i4bk5pg1lrbklc4kna03nqg-kmouth-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ksudoku-14.12.1.tar.xz";
+    sha256 = "1majccia02g7icqh8pad3m91nj94j228s66v25szlwacg2zc86zr";
+    name = "ksudoku-14.12.1.tar.xz";
+    store = "/nix/store/1pbw74v9j5r9x36b2r7yq5k8n9fbcvwz-ksudoku-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kapman-14.12.0.tar.xz";
-    sha256 = "1m99yi09lkldb75qdkwdwx9a0kwy56p2jk4fjivqnxnzz8772795";
-    name = "kapman-14.12.0.tar.xz";
-    store = "/nix/store/jib6jmn5hz17ywz3hvdmn7h5c84bxq2s-kapman-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/cervisia-14.12.1.tar.xz";
+    sha256 = "1xgvk1qar2mg5awkwsc0wzyzmskgv9r6bgbczyy0fjjd9xh0mp75";
+    name = "cervisia-14.12.1.tar.xz";
+    store = "/nix/store/2ifpmknn9aw760hsz4j7cf7kc6x704hl-cervisia-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/marble-14.12.0.tar.xz";
-    sha256 = "0bnj15hb9989gi25l7azw92qd98hfgibf848k2is5h4lw3np74gm";
-    name = "marble-14.12.0.tar.xz";
-    store = "/nix/store/ja7z18z7dv7blyb7p0yblh66sb17whmx-marble-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kcharselect-14.12.1.tar.xz";
+    sha256 = "0rb4dr7ygiks45c73nwab9wg9zdn1xgq93yhkpp23bkfq9ca7z4f";
+    name = "kcharselect-14.12.1.tar.xz";
+    store = "/nix/store/3qpkmwxn855x58k5za6r67rniyzkj006-kcharselect-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ktouch-14.12.0.tar.xz";
-    sha256 = "00c5xqd7503hdspgj1agvpzn5zwm5c37r4pagvarhdmnx38qa51s";
-    name = "ktouch-14.12.0.tar.xz";
-    store = "/nix/store/q3fmq4m4bs8zvrxqm9pc8wqszi9rhm0p-ktouch-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kbruch-14.12.1.tar.xz";
+    sha256 = "180gbax6lrn5qr1l7x1c3i0i2kh1by4j80bif66jxwra505by50z";
+    name = "kbruch-14.12.1.tar.xz";
+    store = "/nix/store/mvjdshn07gw1jn31y7igfzrzdmkpw98d-kbruch-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kmplot-14.12.0.tar.xz";
-    sha256 = "1jfmz7zn0ghdapkf5c92lmjgxnfsd79fx6vmbjxd21pcx0hdy9vg";
-    name = "kmplot-14.12.0.tar.xz";
-    store = "/nix/store/rq5pzyqjsgdih53bnqbz888j7dxigmri-kmplot-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/knetwalk-14.12.1.tar.xz";
+    sha256 = "00b2zkiv3i99k6ri3xljas2fc2ihri84cmckgwrzvpxbdha8wpj8";
+    name = "knetwalk-14.12.1.tar.xz";
+    store = "/nix/store/y0pg73qfkvfdrk3r7xz7yfgzl2s24vg5-knetwalk-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/sweeper-14.12.0.tar.xz";
-    sha256 = "1ms3gzqqd964ar0jfb8piwwq8iw2w23yz7p6p6cxnfxaaghb2mmr";
-    name = "sweeper-14.12.0.tar.xz";
-    store = "/nix/store/pmhqbqf6dyl212dsyv1f46wjsdr9y1mc-sweeper-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/palapeli-14.12.1.tar.xz";
+    sha256 = "1zdbhn7dfrzb18k3rjgm934gjib5kazkgblsl15jxlzw2yfy458i";
+    name = "palapeli-14.12.1.tar.xz";
+    store = "/nix/store/7vjjf69hw3kkwxmnlxfcg44wh7yy1s5i-palapeli-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ktux-14.12.0.tar.xz";
-    sha256 = "0nbamf1x1kxal1ii3j3a7s7vayzbwj0c8if4j9i1kjsvbg75n4mf";
-    name = "ktux-14.12.0.tar.xz";
-    store = "/nix/store/zdvv57q5wrpam3jy63kqp6idbjmfx6ly-ktux-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/okteta-14.12.1.tar.xz";
+    sha256 = "1mw32cjj2kw36frki26nycwi48p1s0wi2v9h85v9dwgk6235i7d8";
+    name = "okteta-14.12.1.tar.xz";
+    store = "/nix/store/mk87jrnhqgcarmc658k4f2fpm1181i3g-okteta-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ktuberling-14.12.0.tar.xz";
-    sha256 = "15iysx248v49zqjrbyhb9mkvyzb1r6h19dx6yxksinppjlnal8yw";
-    name = "ktuberling-14.12.0.tar.xz";
-    store = "/nix/store/j696caafw92py5lbsi7hjn8bf1rhc4mf-ktuberling-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ksnakeduel-14.12.1.tar.xz";
+    sha256 = "14ryx9ydwi23lhf5xr5mn77ixzkirwdg43mrh2cc0rnq440mzalv";
+    name = "ksnakeduel-14.12.1.tar.xz";
+    store = "/nix/store/1mbdk8jijasnkhrzavpv89mzbfrz9b6n-ksnakeduel-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/print-manager-14.12.0.tar.xz";
-    sha256 = "1b1xcdpld37d185827dmx0zrxwdymy83pd2msraizpiw9fy9wy13";
-    name = "print-manager-14.12.0.tar.xz";
-    store = "/nix/store/q2sndrjsxv5zdlh3mvlbkz9zwb9q179v-print-manager-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdelibs-4.14.4.tar.xz";
+    sha256 = "0h255hhl46r7ax9hm9sr7qddljwzfky2ssh695ml3svfwg52mihl";
+    name = "kdelibs-4.14.4.tar.xz";
+    store = "/nix/store/nky571v70dk45hy9jfvii63amga1qx55-kdelibs-4.14.4.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdegraphics-mobipocket-14.12.0.tar.xz";
-    sha256 = "07wxyj1875n3gidfbhcc0ax014vx7hi1m2619lrkdzgwj4kky51g";
-    name = "kdegraphics-mobipocket-14.12.0.tar.xz";
-    store = "/nix/store/1pxy18rk3m63dximc68h8sbk4hklxgjb-kdegraphics-mobipocket-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdesdk-strigi-analyzers-14.12.1.tar.xz";
+    sha256 = "1bsf1dgb2039jjzqy6pr66yw08kxbn5xpna0bfmrbiw4pprlmbi4";
+    name = "kdesdk-strigi-analyzers-14.12.1.tar.xz";
+    store = "/nix/store/6sfiw6s55wnsnsyh0sas9s3f8fbpwnw4-kdesdk-strigi-analyzers-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kfloppy-14.12.0.tar.xz";
-    sha256 = "1i4rk1a470pxr62pd064d9bzdjx9agnw4pnb0yzj5jz6n1bw3ck3";
-    name = "kfloppy-14.12.0.tar.xz";
-    store = "/nix/store/piqwkhkw7qdr80nkj3if28m51mfpv0b4-kfloppy-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/svgpart-14.12.1.tar.xz";
+    sha256 = "18r6n6wh8yg5wmd5wyc8sf6k994ghfknanlp7l1pcqwqa6wfv6rx";
+    name = "svgpart-14.12.1.tar.xz";
+    store = "/nix/store/hcxrbw696pca5z4p95ws7373x55bi9lj-svgpart-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdesdk-thumbnailers-14.12.0.tar.xz";
-    sha256 = "0ij0wi08f6vqlpv2f776g9rq64wniscy0fq61q03wz2c50q0dawk";
-    name = "kdesdk-thumbnailers-14.12.0.tar.xz";
-    store = "/nix/store/mfqphg97ad2rfpgy2rixk3pk63k2a69s-kdesdk-thumbnailers-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdenetwork-filesharing-14.12.1.tar.xz";
+    sha256 = "0id8qmr432ygkfmcq3mfr3zv0w58393w0z5pd86k8nnkz43nh208";
+    name = "kdenetwork-filesharing-14.12.1.tar.xz";
+    store = "/nix/store/dazj5495njhw8bdyizpx0af9r20bvj5a-kdenetwork-filesharing-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/svgpart-14.12.0.tar.xz";
-    sha256 = "18kx8mdah27wr0ymc14dddnqdhwf0chsyr2p8lap9ykrsj0a2im0";
-    name = "svgpart-14.12.0.tar.xz";
-    store = "/nix/store/swilx0m2y889vdjky04x2gvp13wpg4za-svgpart-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ffmpegthumbs-14.12.1.tar.xz";
+    sha256 = "1q6ayhxrsq3y5yvrawsvr88pzl7vcz5ms6dq0sgd4mad83kwl5yj";
+    name = "ffmpegthumbs-14.12.1.tar.xz";
+    store = "/nix/store/11nyk47q1i4qh92kdzw3l6gi5nqhja5b-ffmpegthumbs-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ksystemlog-14.12.0.tar.xz";
-    sha256 = "11hplmi99japa30fnw9mjbm3dqhm6a7hzsc6b94avy2lrj0j4djg";
-    name = "ksystemlog-14.12.0.tar.xz";
-    store = "/nix/store/dh7s91fkm6rimd3m4k5cy2c0d7sggvxg-ksystemlog-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kmix-14.12.1.tar.xz";
+    sha256 = "1zk1c1m1zihb4wih2330a95gd1skakwsx0vccxp8np3nsh71z3fa";
+    name = "kmix-14.12.1.tar.xz";
+    store = "/nix/store/5y3gdnaa0a8nhpd5a2abp3ixcdnmg9im-kmix-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/analitza-14.12.0.tar.xz";
-    sha256 = "1979af1pvykd38n04dhsglvg6mm69r2i3kh03kfda0n6hpm35y7a";
-    name = "analitza-14.12.0.tar.xz";
-    store = "/nix/store/3jsm9wgk55az0yj57x9zhj4l41zimf4z-analitza-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/audiocd-kio-14.12.1.tar.xz";
+    sha256 = "1wi3mwx9v7lh71ciar29c1bprwh2lgq46yq3kx5gq7wz20cx54hh";
+    name = "audiocd-kio-14.12.1.tar.xz";
+    store = "/nix/store/6h2dlw28xi87axxdglbkjz2jyjl78ijv-audiocd-kio-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kblocks-14.12.0.tar.xz";
-    sha256 = "1dcc3d540am82q1flrx1fv2n9rl0ajp1s7hbwvvg8hhk53j7nmyw";
-    name = "kblocks-14.12.0.tar.xz";
-    store = "/nix/store/87dsl116z98apigrlai125l3gdxng5na-kblocks-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/lskat-14.12.1.tar.xz";
+    sha256 = "19q5qzfh1dczkdz612hw21849h438dhl21ghbfm5hi5m04vmn8rc";
+    name = "lskat-14.12.1.tar.xz";
+    store = "/nix/store/awrjks0ihywpqygz8aqwrxn53yd8sljb-lskat-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kajongg-14.12.0.tar.xz";
-    sha256 = "1z899189dz8v4yzrp2v6w237ad3z1s4i0nhms9n0i56w1ig294rm";
-    name = "kajongg-14.12.0.tar.xz";
-    store = "/nix/store/hqpzdvyrg7nzsbczh3z3czj5nvbas4im-kajongg-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kmahjongg-14.12.1.tar.xz";
+    sha256 = "1pbq9f6zb96v98sz94kz979z5scpqzvc5fp4nxs2dg1rx1la8qxl";
+    name = "kmahjongg-14.12.1.tar.xz";
+    store = "/nix/store/kk2rlvdl5hm4b0ms3i5pvs1r6lh5ipbh-kmahjongg-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/konquest-14.12.0.tar.xz";
-    sha256 = "0l2mfwd76zirj99xkkwhhmna0ap68jdspf3xm2vvrdnzrjl25p6p";
-    name = "konquest-14.12.0.tar.xz";
-    store = "/nix/store/igbysdi86kzqkfrkbd7l3kj555ggym9w-konquest-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kde-workspace-4.11.15.tar.xz";
+    sha256 = "1y7df6mar72lzy1dan7v5wwgf2w669b0hkrdb6ai1s3whmqr611a";
+    name = "kde-workspace-4.11.15.tar.xz";
+    store = "/nix/store/pmn8vgwjdszsl46pra65vn5i7pxfj7g4-kde-workspace-4.11.15.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/ktimer-14.12.0.tar.xz";
-    sha256 = "070b53x5lxpbqn6s1kbdgnxbl6r4wfj65q7g7b775qk1vsmqf0a0";
-    name = "ktimer-14.12.0.tar.xz";
-    store = "/nix/store/m1ywa7sf68jhp7m6gh175lm0by0rap2l-ktimer-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkdeedu-14.12.1.tar.xz";
+    sha256 = "03jic27ghfz2gpbn2nb69qiiip4vgy3y4as8qx328cl39l5vh8d4";
+    name = "libkdeedu-14.12.1.tar.xz";
+    store = "/nix/store/1l6fwf3bb28myf3k3hsiv27gk8ar6gz1-libkdeedu-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kcachegrind-14.12.0.tar.xz";
-    sha256 = "1sqc88iqvn1q40mr0xs1ikf7ymkj1lknqsf1m2sxipr6mvw0qrib";
-    name = "kcachegrind-14.12.0.tar.xz";
-    store = "/nix/store/m0rs5giyw0vliy34zv408pdqsfffwla9-kcachegrind-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ktouch-14.12.1.tar.xz";
+    sha256 = "07z1nkyc4hxjd39pczkv1z6dxdjn3334wnv778mdrf98lm77vjxd";
+    name = "ktouch-14.12.1.tar.xz";
+    store = "/nix/store/wvgsj2m324xic0rjr6kyi7pfwqnfpmzq-ktouch-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kompare-14.12.0.tar.xz";
-    sha256 = "12nnjk2ybx9ayd4ljln4s23q9q5116ihk2jc1nmal8476229cgwb";
-    name = "kompare-14.12.0.tar.xz";
-    store = "/nix/store/m0ivnqj7iablv1j70lzn5s1nc6782x30-kompare-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kblocks-14.12.1.tar.xz";
+    sha256 = "0qk5g5karl29g4hbpl7lfgahv71as3mj6j604cpd2wiwma05qa2s";
+    name = "kblocks-14.12.1.tar.xz";
+    store = "/nix/store/wgjmvym6jg44xr5mzgw3pb77w1ya8s2h-kblocks-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkdeedu-14.12.0.tar.xz";
-    sha256 = "0nzcxv891sqchwp2ly976x0nkkmf358va71dyc2lh77lk49c5s0v";
-    name = "libkdeedu-14.12.0.tar.xz";
-    store = "/nix/store/ifdkzl1w818733dk1rpbigagky5ddmq7-libkdeedu-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kqtquickcharts-14.12.1.tar.xz";
+    sha256 = "026am7l64m721vv3l79z6v3avxq94z1vrzx1ifwf8p001inf4ydy";
+    name = "kqtquickcharts-14.12.1.tar.xz";
+    store = "/nix/store/5ppmqjmqizw31x1yjnzmicybln433l9a-kqtquickcharts-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kubrick-14.12.0.tar.xz";
-    sha256 = "062wxig5fvw1chxqg8318gfdjdzbzql5q2nj7y6qm24yz0hlrrr6";
-    name = "kubrick-14.12.0.tar.xz";
-    store = "/nix/store/ac9xsf578irlbhq2if7vlsfbjddknf33-kubrick-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/sweeper-14.12.1.tar.xz";
+    sha256 = "0c3kqnjwi5q24k7b05dr5mygd3ps0r1s9cbs49r9zikswz7gky1d";
+    name = "sweeper-14.12.1.tar.xz";
+    store = "/nix/store/1nwklpfvdggaxadjc3396j8qgwdl619h-sweeper-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kbreakout-14.12.0.tar.xz";
-    sha256 = "156g5hsra3c7a6b8akyaq02d6sjbw2hnsql4p2cb2dc49mgmd96w";
-    name = "kbreakout-14.12.0.tar.xz";
-    store = "/nix/store/aqfr553raxyfa8pm0xw3dkwxrslkdhxa-kbreakout-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kopete-14.12.1.tar.xz";
+    sha256 = "1pkgzlq7scz0pvmn2dis128rh2hdfxhbg6imn4mwrizmlpaycb98";
+    name = "kopete-14.12.1.tar.xz";
+    store = "/nix/store/gcj1qvbh1m7hbbyfdsl1nypc07nzy0yn-kopete-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/bomber-14.12.0.tar.xz";
-    sha256 = "0g4qw7prgv8bv7c136ssvgh16v23xavi5vqgjkglq1ki57dacz0b";
-    name = "bomber-14.12.0.tar.xz";
-    store = "/nix/store/a40vlvicyl5nqyr1z6siyahvqk9q8mdj-bomber-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kbounce-14.12.1.tar.xz";
+    sha256 = "1x726x5x6cpdnig0wmam7zzigj33afwswdmxxgspnpimkybwpy0f";
+    name = "kbounce-14.12.1.tar.xz";
+    store = "/nix/store/w5dhnrmkm982i7kw1j9j5rf09z22cka9-kbounce-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/libkmahjongg-14.12.0.tar.xz";
-    sha256 = "0n74zawrdybalw7ganwb3lbsnnf2rpj29asgvqdmnsvzi17x39f7";
-    name = "libkmahjongg-14.12.0.tar.xz";
-    store = "/nix/store/dnsp47jn26q7pry8p60rsjyjfix12yq3-libkmahjongg-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kanagram-14.12.1.tar.xz";
+    sha256 = "07lz09armwr4j594pn30d617ngxcn8n3yxikm79ck5020gx4wvgx";
+    name = "kanagram-14.12.1.tar.xz";
+    store = "/nix/store/cxxfxxpmnk70i9cx0cgx7k6jdg32s73f-kanagram-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/granatier-14.12.0.tar.xz";
-    sha256 = "16x8wwjmf217nzmk5ysclca790b22yww97g86b96vdbn6hs6fhmq";
-    name = "granatier-14.12.0.tar.xz";
-    store = "/nix/store/vs8cl3ix9l2cl4sjaapspncaqwagzr8a-granatier-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/zeroconf-ioslave-14.12.1.tar.xz";
+    sha256 = "12ri1dbbzc9dwx2n843979yvh93a9yrzpprk9jdmjr1hkna8rgmy";
+    name = "zeroconf-ioslave-14.12.1.tar.xz";
+    store = "/nix/store/5jhzsqxdfzh1zw1d103np2rm34jdj945-zeroconf-ioslave-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-dev-scripts-14.12.0.tar.xz";
-    sha256 = "0a4babknaki4148q23bqba13cdq4wsn4k9n3lv1pcj31f8q7nh9x";
-    name = "kde-dev-scripts-14.12.0.tar.xz";
-    store = "/nix/store/whwyqc1sp9by71capy0z166c68c780h3-kde-dev-scripts-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/libkeduvocdocument-14.12.1.tar.xz";
+    sha256 = "0nqjcddjmapgadlkv97banjk5fh7p355hfxcbspksyndsgplz1hv";
+    name = "libkeduvocdocument-14.12.1.tar.xz";
+    store = "/nix/store/zcxv7zv41p63pij7d37wdp4hcll77ldc-libkeduvocdocument-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdegraphics-thumbnailers-14.12.0.tar.xz";
-    sha256 = "1h52v41hbny5iz1pcpqz1igykhzgz7gfkrw8rgws00xgz755mxg4";
-    name = "kdegraphics-thumbnailers-14.12.0.tar.xz";
-    store = "/nix/store/8fxrk1d9l948fqzwqirdz137jl7cysgb-kdegraphics-thumbnailers-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kmousetool-14.12.1.tar.xz";
+    sha256 = "0k38qj2hv9k846fba4sxdg1biplbdn5hfmfhx5qmc6g6h8xrs2dr";
+    name = "kmousetool-14.12.1.tar.xz";
+    store = "/nix/store/dv7j6rb4688zzlp36l45f2h0vzykvybj-kmousetool-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kalgebra-14.12.0.tar.xz";
-    sha256 = "0njy79cflh9q5yn07v01d5z7za8wsb5lgz4rd3fx8wb4y2jpg5vd";
-    name = "kalgebra-14.12.0.tar.xz";
-    store = "/nix/store/0jy6nql2ci9psdj8zlcqphwzyhn39n9h-kalgebra-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kolourpaint-14.12.1.tar.xz";
+    sha256 = "15vkd7i35myfi9m11p52g8x7dlkvf06fa400r9vbw321fza2gyjc";
+    name = "kolourpaint-14.12.1.tar.xz";
+    store = "/nix/store/dqi11m0gnkyrfppdlibvgv2gbycpjqm6-kolourpaint-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/mplayerthumbs-14.12.0.tar.xz";
-    sha256 = "0h8jj1jj8fkqgib967hygpw7dplcq1855bqz03av87gq3x17c697";
-    name = "mplayerthumbs-14.12.0.tar.xz";
-    store = "/nix/store/b2k41zigikdpbplijwxs75fy7mx373g9-mplayerthumbs-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kgeography-14.12.1.tar.xz";
+    sha256 = "04g2sw2r1i8kc85n9igk15kmk3hc8gdci52lxk4ca04bxcif7061";
+    name = "kgeography-14.12.1.tar.xz";
+    store = "/nix/store/zl0qg5scvgmzsq6c7l4s2rs4dh6v243h-kgeography-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/cantor-14.12.0.tar.xz";
-    sha256 = "1q2va4a5kw20gb0mmyw8wzsgrm63s2ilgs3v1svah7n7l4jn2dar";
-    name = "cantor-14.12.0.tar.xz";
-    store = "/nix/store/a4pnbi3akn65gd2drwnvrc07x3sfxdp3-cantor-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/dolphin-plugins-14.12.1.tar.xz";
+    sha256 = "0sjfm5ry54h56vbbch11js50a70pvwbkinyxxgyvs6g260ngpkx2";
+    name = "dolphin-plugins-14.12.1.tar.xz";
+    store = "/nix/store/1cknwl7y4djaq1cwjj3g38k8w8gi6zwc-dolphin-plugins-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/okular-14.12.0.tar.xz";
-    sha256 = "1rdd1vv730ahz2y6cj7m55mzayk06x0wcw8lsswpjjzkam9zgv7a";
-    name = "okular-14.12.0.tar.xz";
-    store = "/nix/store/1mkglpmjsshiffbpnvpkqmxrvkhrlsj3-okular-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kreversi-14.12.1.tar.xz";
+    sha256 = "1011262n5zh6hji7xxgq3k2hkgh0hqhpvk9krw22plda4nww2xwc";
+    name = "kreversi-14.12.1.tar.xz";
+    store = "/nix/store/rbc1h7c1v7bdzgwxqw5xs2x19rn4z9q4-kreversi-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kde-wallpapers-14.12.0.tar.xz";
-    sha256 = "0af8w4gzw91xqqbq8s5kx7nj12767bkbfakd4fjpskhvchw1zbgq";
-    name = "kde-wallpapers-14.12.0.tar.xz";
-    store = "/nix/store/abyzxhkvdk1n13sn67pwhg7x7z5s5ysd-kde-wallpapers-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdepim-runtime-4.14.4.tar.xz";
+    sha256 = "08axhahiqv77cr6ssvh1cadqjvv1064w5l94wxadnyq3vz8kl6kz";
+    name = "kdepim-runtime-4.14.4.tar.xz";
+    store = "/nix/store/rwsx6c3s4nc7vkcfk0c39jbp7f5f0rvp-kdepim-runtime-4.14.4.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kwalletmanager-14.12.0.tar.xz";
-    sha256 = "15ic4cckfg9477dwafha64z16w85h19six59b9nb5z62kkhnr4i9";
-    name = "kwalletmanager-14.12.0.tar.xz";
-    store = "/nix/store/fzhwrxjqxpc6rif1jm8g5jkzcqmhpqbq-kwalletmanager-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdf-14.12.1.tar.xz";
+    sha256 = "1cvd7ydk277crv1wiw7sn72mv9lf5pqk56gylfmzr63mr7dyj5iz";
+    name = "kdf-14.12.1.tar.xz";
+    store = "/nix/store/5caacq7s0yh79mqykwj5wydj3b5gyl83-kdf-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kbruch-14.12.0.tar.xz";
-    sha256 = "1lwfaa6mjf1pdh83cjnyh2az0m32mpms59yfjdkj01v3qc64j0mv";
-    name = "kbruch-14.12.0.tar.xz";
-    store = "/nix/store/gjiq2ksgs5pp49w0z0cclfd5gd7sz0lj-kbruch-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kiten-14.12.1.tar.xz";
+    sha256 = "0518zbvgn3w00b7lxfivrgrp8xrpb09rf9cf9zdxdl2z37gxmvmv";
+    name = "kiten-14.12.1.tar.xz";
+    store = "/nix/store/8dl8yv38wpv199jjgw3kdl8rajxnnc77-kiten-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/zeroconf-ioslave-14.12.0.tar.xz";
-    sha256 = "118mcj19ma9s5bazh96d93gsnyxkqfqbmm2f72xr5akr43ykdvng";
-    name = "zeroconf-ioslave-14.12.0.tar.xz";
-    store = "/nix/store/0ymb34pd5r692gpqkjs27v66a4a74gpf-zeroconf-ioslave-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdenetwork-strigi-analyzers-14.12.1.tar.xz";
+    sha256 = "1xdb3hm7iad2wvbwqaa5bbqzgg6xdbbv68xfjajpx8k9cn20kh9r";
+    name = "kdenetwork-strigi-analyzers-14.12.1.tar.xz";
+    store = "/nix/store/1widcjdd8hzy1dnabg9px06yjc0k7ncf-kdenetwork-strigi-analyzers-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kdesdk-strigi-analyzers-14.12.0.tar.xz";
-    sha256 = "1nsxjkq9chzb3dsknbznjccrgmpqix6rsbkn8anlqz672d7gghkn";
-    name = "kdesdk-strigi-analyzers-14.12.0.tar.xz";
-    store = "/nix/store/5jp6i86lwdsql4h3pnfb08dj609bzhxy-kdesdk-strigi-analyzers-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kcachegrind-14.12.1.tar.xz";
+    sha256 = "01fa9b73ymym5qyd5lirb4cf6c37x02a1a9ls2qgzswflm557d49";
+    name = "kcachegrind-14.12.1.tar.xz";
+    store = "/nix/store/k4y83g821js66c35bc6x2r8m1924vd4f-kcachegrind-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/artikulate-14.12.0.tar.xz";
-    sha256 = "10hv94p1sdfb28x8p2yxnh2bc46kjnkffhciw4sz7fnb2w3y5n1p";
-    name = "artikulate-14.12.0.tar.xz";
-    store = "/nix/store/bdi9dcf1ga395hxhlszs86jxi2hb63y7-artikulate-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kstars-14.12.1.tar.xz";
+    sha256 = "08px9765vl6hpmy39wyhlbm4d3y5wh82w33g2fppx4d9bxmpz166";
+    name = "kstars-14.12.1.tar.xz";
+    store = "/nix/store/plbszpr250pr7x41578a4b5n329wgl4l-kstars-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/bovo-14.12.0.tar.xz";
-    sha256 = "0gg8sb07gxg0pq2k9ra5y6ymynbyqa2gwgkpp2222qcxnhzsdlsb";
-    name = "bovo-14.12.0.tar.xz";
-    store = "/nix/store/22y68qd8bsd3yixd38pwzldpk9hzinr8-bovo-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kdepim-4.14.4.tar.xz";
+    sha256 = "0jpbc84xv07j2qynkn4mhmwlldbmjg6v7dqc1028kfk7sbcahhf2";
+    name = "kdepim-4.14.4.tar.xz";
+    store = "/nix/store/shap58rcwhg13766v7zm28nxr6rn09gw-kdepim-4.14.4.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/oxygen-icons-14.12.0.tar.xz";
-    sha256 = "1gh6k17clb532by8k57gsfalibza8yzb39xbh2h9c7yr84wr7s2b";
-    name = "oxygen-icons-14.12.0.tar.xz";
-    store = "/nix/store/g3pxfy1l8hy0b6clphyp7lwg08kx4mcz-oxygen-icons-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/ktuberling-14.12.1.tar.xz";
+    sha256 = "1ghymw6ljvkd9wi4j0f1n8gjkhxfkqvmb8n36lasrfr27v57z68v";
+    name = "ktuberling-14.12.1.tar.xz";
+    store = "/nix/store/c4m2nwfbjwqgc9ydq6macg4zkmrsd7v6-ktuberling-14.12.1.tar.xz";
   }
   {
-    url = "${mirror}/stable/applications/14.12.0/src/kamera-14.12.0.tar.xz";
-    sha256 = "1cd9wsvkazcvzxbfsb6zz58g63x0aygcpdxflr99csl6rn02j70b";
-    name = "kamera-14.12.0.tar.xz";
-    store = "/nix/store/jl4dbfgixj8awdl671xcsjf8f1ywdnf6-kamera-14.12.0.tar.xz";
+    url = "${mirror}/stable/applications/14.12.1/src/kblackbox-14.12.1.tar.xz";
+    sha256 = "0cxyzlsvhw9rg3b9c558zbqr3ijbzyx5as9g92ald8w7qjja5jnv";
+    name = "kblackbox-14.12.1.tar.xz";
+    store = "/nix/store/rnz72ryzp7mcxk83l71rw7br3k6hamr9-kblackbox-14.12.1.tar.xz";
+  }
+  {
+    url = "${mirror}/stable/applications/14.12.1/src/kalgebra-14.12.1.tar.xz";
+    sha256 = "0pn4scp7y7ih60jaq39kanwgsc2aslb41v9xw8322kk8q4gyc8g4";
+    name = "kalgebra-14.12.1.tar.xz";
+    store = "/nix/store/c3gmynlqgyhdx3nghhwgk8i85qqysjsj-kalgebra-14.12.1.tar.xz";
+  }
+  {
+    url = "${mirror}/stable/applications/14.12.1/src/kdeedu-data-14.12.1.tar.xz";
+    sha256 = "0hyqwkva7bgi43fgad4caz8q4pcb9kx5czpc3d8nksk5q28a1llg";
+    name = "kdeedu-data-14.12.1.tar.xz";
+    store = "/nix/store/53ksfs7gxzr33sgdbfxk4ydjzzl2c7y3-kdeedu-data-14.12.1.tar.xz";
+  }
+  {
+    url = "${mirror}/stable/applications/14.12.1/src/kigo-14.12.1.tar.xz";
+    sha256 = "100rrip6w08ld2xgwdm2dryk8qa92dssdz0a0iykgklddq6dvxr1";
+    name = "kigo-14.12.1.tar.xz";
+    store = "/nix/store/ggvs29ryi85ig0r9z3jq259kvyq1k1h0-kigo-14.12.1.tar.xz";
+  }
+  {
+    url = "${mirror}/stable/applications/14.12.1/src/print-manager-14.12.1.tar.xz";
+    sha256 = "1ad9a23cfivyzfgajg1bn10n2glp2ks8yqkl5f0xk5alyldzbir6";
+    name = "print-manager-14.12.1.tar.xz";
+    store = "/nix/store/p445xkdbm1dqqb3p2x10rag6xccidp9c-print-manager-14.12.1.tar.xz";
+  }
+  {
+    url = "${mirror}/stable/applications/14.12.1/src/kshisen-14.12.1.tar.xz";
+    sha256 = "1b0csn1ngpcwcl8iwv02hy1gb6hk13453khzgya6ckixk5szcdy7";
+    name = "kshisen-14.12.1.tar.xz";
+    store = "/nix/store/1hx5ws8bbzh0lnmjp0x8ln1s7rv3x62a-kshisen-14.12.1.tar.xz";
   }
 ]
diff --git a/pkgs/applications/kde-apps-14.12/manifest.sh b/pkgs/applications/kde-apps-14.12/manifest.sh
index b6a27374a1aa..487e505ccd0f 100755
--- a/pkgs/applications/kde-apps-14.12/manifest.sh
+++ b/pkgs/applications/kde-apps-14.12/manifest.sh
@@ -5,7 +5,7 @@ if [ $# -eq 0 ]; then
   # The extra slash at the end of the URL is necessary to stop wget
   # from recursing over the whole server! (No, it's not a bug.)
   $(nix-build ../../.. -A autonix.manifest) \
-      http://download.kde.org/stable/applications/14.12.0/ \
+      http://download.kde.org/stable/applications/14.12.1/ \
       -A '*.tar.xz'
 
 else
diff --git a/pkgs/applications/kde-apps-14.12/renames.nix b/pkgs/applications/kde-apps-14.12/renames.nix
index 9d40bbca4df6..011cb77337b2 100644
--- a/pkgs/applications/kde-apps-14.12/renames.nix
+++ b/pkgs/applications/kde-apps-14.12/renames.nix
@@ -2,11 +2,16 @@
 { }:
 {
 "Analitza5" = "analitza";
+"Backend" = "kde-workspace";
 "CTest" = "sweeper";
 "ECM" = "extra-cmake-modules";
+"Gpgmepp" = "kdepimlibs";
 "JDns" = "kopete";
+"KDE4Workspace" = "kde-workspace";
 "KDEGames" = "libkdegames";
+"KDeclarative" = "kdelibs";
 "KSane" = "libksane";
+"KdepimLibs" = "kdepimlibs";
 "LibKEduVocDocument" = "libkeduvocdocument";
 "LibKdeEdu" = "libkdeedu";
 "LibKompareDiff2" = "libkomparediff2";
diff --git a/pkgs/build-support/autonix/default.nix b/pkgs/build-support/autonix/default.nix
index cc3b1bb259b2..ec4a2beb4d01 100644
--- a/pkgs/build-support/autonix/default.nix
+++ b/pkgs/build-support/autonix/default.nix
@@ -48,6 +48,7 @@ let
     , mkDerivation ? mkDerivation
     , preResolve ? id # modify package set before dependency resolution
     , postResolve ? id # modify package set after dependency resolution
+    , renames ? {}
     , scope ? {}
     }:
     let
@@ -61,7 +62,10 @@ let
 
       derive = mapAttrs (name: mkDerivation);
 
-      packages = importPackages dir { inherit mirror; };
+      renames_ =
+        if renames == {} then (import (dir + "/renames.nix") {}) else renames;
+
+      packages = importPackages dir renames_ { inherit mirror; };
 
     in derive (postResolve (resolve (preResolve packages)));
 
@@ -112,7 +116,7 @@ let
     in
       fold (f: x: f x) orig [ withNames bestVersions ];
 
-  importPackages = path: manifestScope:
+  importPackages = path: renames: manifestScope:
     let
 
       # Do not allow any package to depend on itself.
@@ -124,8 +128,6 @@ let
                     else id);
         in mapAttrs removeSelfDep;
 
-      renames = import (path + "/renames.nix") {};
-
       renamed = dep: renames."${dep}" or dep;
 
       manifest = importManifest (path + "/manifest.nix") manifestScope;
diff --git a/pkgs/desktops/plasma-5.1/default.nix b/pkgs/desktops/plasma-5.1/default.nix
index 864cc32f7793..4c6c37a152a6 100644
--- a/pkgs/desktops/plasma-5.1/default.nix
+++ b/pkgs/desktops/plasma-5.1/default.nix
@@ -130,7 +130,7 @@ let
 
   plasma5 = generateCollection ./. {
     inherit (kf5) mkDerivation;
-    inherit mirror preResolve postResolve scope;
+    inherit mirror preResolve postResolve renames scope;
   };
 
 in
diff --git a/pkgs/development/libraries/kde-frameworks-5.5/default.nix b/pkgs/development/libraries/kde-frameworks-5.5/default.nix
index aabbba409808..aac9eecb9319 100644
--- a/pkgs/development/libraries/kde-frameworks-5.5/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.5/default.nix
@@ -177,7 +177,7 @@ let
     };
 
   kf5 = generateCollection ./. {
-    inherit mirror mkDerivation preResolve postResolve scope;
+    inherit mirror mkDerivation preResolve postResolve renames scope;
   };
 
 in
