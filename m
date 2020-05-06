From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add other cnijfilter versions, normalize patch prefixes.
Date: Wed, 06 May 2020 11:36:06 +0000
Message-ID: <87083.patch.2f3d37659570@nixpkgs.nixlore.dev>
In-Reply-To: <87083@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083/commits/2f3d37659570985fddd6353d17f04df0e4a57f96
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drivers/cnijfilter-common/default.nix     | 419 +++++++++++++++++-
 .../cups/drivers/cnijfilter-common/ecnij.sh   |   9 +-
 .../drivers/cnijfilter-common/generic.nix     |   7 +-
 .../cnijfilter-2.60-1-canonip4200.ppd.patch   | 230 ++++++++++
 ...nijfilter-2.60-1-canonip4200.ppd.patch.bz2 | Bin 2265 -> 0 bytes
 .../cnijfilter-2.60-1-png_jmpbuf-fix.patch    |   4 +-
 .../cnijfilter-2.60-1-pstocanonij.patch       |   4 +-
 .../cnijfilter-2.70-1-png_jmpbuf-fix.patch    |   4 +-
 .../patches/cnijfilter-3.00-6-cups-1.6.patch  |   4 +-
 .../patches/cnijfilter-3.70-1-libdl.patch     |   4 +-
 .../cnijfilter-3.70-5-abi_x86_32.patch        |  20 +-
 .../cnijfilter-4.00-1-libexec-backend.patch   |   4 +-
 .../cnijfilter-4.00-1-libexec-cups.patch      |   4 +-
 .../patches/cnijfilter-4.00-4-ppd.patch       |   4 +-
 .../cnijfilter-4.00-5-abi_x86_32.patch        |  12 +-
 .../patches/cnijfilter-4.00-6-headers.patch   |   4 +-
 16 files changed, 691 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch
 delete mode 100644 pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch.bz2

diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/default.nix b/pkgs/misc/cups/drivers/cnijfilter-common/default.nix
index 964fa4f6f223..eb81e467c9c8 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/default.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/default.nix
@@ -7,15 +7,345 @@
   automake,
   libtool,
   pkg-config,
+  rpmextract,
   glib,
   gtk2,
   popt,
-  libxml2
+  libxml2,
+  libtiff,
+  libpng,
+  libusb1
 }:
 let
   mkDriverPackage = import ./generic.nix
     { inherit stdenv autoconf automake libtool glib; };
 in {
+  cnijfilter_2_60 = mkDriverPackage [
+    { id = "256"; model = "ip2200"; }
+    { id = "260"; model = "ip4200"; }
+    { id = "265"; model = "ip6600d"; }
+    { id = "266"; model = "ip7700"; }
+    { id = "273"; model = "mp500"; }
+  ] {
+    version = "2.60";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/3/0900007183/02/cnijfilter-common-2.60-4.src.rpm";
+      sha256 = "13swb8rvcvn4wdlg6v2hn03dpi4fa05pr2xrq390yisxwnvkjr4f";
+    };
+    unpackCmd = ''
+      rpmextract $src
+      tar xvf cnijfilter-common-2.60-4.tar.gz
+    '';
+    patches = [
+      ./patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch
+      ./patches/cnijfilter-2.60-1-pstocanonij.patch
+      ./patches/cnijfilter-2.70-4-libxml2.patch
+      ./patches/cnijfilter-2.60-1-canonip4200.ppd.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.00-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng ];
+    nativeBuildInputs = [ rpmextract ];
+    postSetup = ''
+      PRINTER_SRC=(''${PRINTER_SRC/lgmon/stsmon})
+    '';
+  };
+
+  cnijfilter_2_70 = mkDriverPackage [
+    { id = "291"; model = "mp160"; }
+    { id = "292"; model = "ip3300"; }
+    { id = "293"; model = "mp510"; }
+    { id = "294"; model = "ip4300"; }
+    { id = "295"; model = "mp600"; }
+    { id = "311"; model = "ip2500"; }
+    { id = "312"; model = "ip1800"; }
+    { id = "253"; model = "ip90"; }
+  ] {
+    version = "2.70";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/5/0900007185/02/cnijfilter-common-2.70-2.src.rpm";
+      sha256 = "1ypm94zvgv103478r20ql4rfs2wlhmq2ssfs1h68j5q50lswk70g";
+    };
+    unpackCmd = ''
+      rpmextract $src
+      tar xvf cnijfilter-common-2.70-2.tar.gz
+    '';
+    patches = [
+      ./patches/cnijfilter-2.70-4-ppd.patch
+      ./patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
+      ./patches/cnijfilter-2.70-4-libxml2.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.00-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng ];
+    nativeBuildInputs = [ rpmextract ];
+  };
+
+  cnijfilter_2_80 = mkDriverPackage [
+    { id = "315"; model = "mp140"; }
+    { id = "316"; model = "mp210"; }
+    { id = "319"; model = "ip3500"; }
+    { id = "328"; model = "mp520"; }
+    { id = "326"; model = "ip4500"; }
+    { id = "327"; model = "mp610"; }
+  ] {
+    version = "2.80";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/1/0100000841/01/cnijfilter-common-2.80-1.tar.gz";
+      sha256 = "1qb4kwi1j86vj0cr0rx71avks8x5nbzzlc5gykcc3pyfrz4malqp";
+    };
+    patches = [
+      ./patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-2.80-1-libexec-backend.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.00-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng ];
+  };
+
+  cnijfilter_2_90 = mkDriverPackage [
+    { id = "303"; model = "ip100"; }
+    { id = "331"; model = "ip2600"; }
+  ] {
+    version = "2.90";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/2/0100001192/01/cnijfilter-common-2.90-1.tar.gz";
+      sha256 = "1nsalni7r326ac1691m9y3pp1il8rnkp3m49j8xn9cl1mjsi6lyf";
+    };
+    patches = [
+      ./patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
+      ./patches/cnijfilter-2.80-1-libexec-backend.patch
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.00-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng ];
+  };
+
+  cnijfilter_3_00 = mkDriverPackage [
+    { id = "346"; model = "ip1900"; }
+    { id = "333"; model = "ip3600"; }
+    { id = "334"; model = "ip4600"; }
+    { id = "342"; model = "mp190"; }
+    { id = "341"; model = "mp240"; }
+    { id = "338"; model = "mp540"; }
+    { id = "336"; model = "mp630"; }
+  ] {
+    version = "3.00";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/6/0100001606/01/cnijfilter-common-3.00-1.tar.gz";
+      sha256 = "0vd5gpzi8zz62i1qd697hc7vrvy69ad8i2331rgyc0fqrg10kkzh";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.40-4-libpng15.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.00-1-libexec-backend.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.00-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng ];
+  };
+
+  cnijfilter_3_10 = mkDriverPackage [
+    { id = "347"; model = "mx860"; }
+    { id = "348"; model = "mx320"; }
+    { id = "349"; model = "mx330"; }
+  ] {
+    version = "3.10";
+    src = fetchurl {
+      url = "http://files.canon-europe.com/files/soft33571/software/cnijfilter-source-3.10-1.tar.gz";
+      sha256 = "1xhrjdwvxrhs3a4snp3fwp6r04jx36pmss17csly0rp2i2f4az45";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.40-4-libpng15.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.10-1-libdl.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng gtk2 pkg-config ];
+  };
+
+  cnijfilter_3_20 = mkDriverPackage [
+    { id = "356"; model = "mp250"; }
+    { id = "357"; model = "mp270"; }
+    { id = "358"; model = "mp490"; }
+    { id = "359"; model = "mp550"; }
+    { id = "360"; model = "mp560"; }
+    { id = "361"; model = "ip4700"; }
+    { id = "362"; model = "mp640"; }
+  ] {
+    version = "3.20";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/7/0100002367/01/cnijfilter-source-3.20-1.tar.gz";
+      sha256 = "16hb3056dqmzhl6kqxqzs929zxf97nsf23la1kmvli36kpbxri1g";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-1-libdl.patch
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.40-4-libpng15.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng gtk2 pkg-config ];
+  };
+
+  cnijfilter_3_30 = mkDriverPackage [
+    { id = "364"; model = "ip2700"; }
+    { id = "365"; model = "mx340"; }
+    { id = "366"; model = "mx350"; }
+    { id = "367"; model = "mx870"; }
+  ] {
+    version = "3.30";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/4/0100002724/01/cnijfilter-source-3.30-1.tar.gz";
+      sha256 = "15p4pi85xxvp9g5s727m75m10ac8h71wpbsvnlm0vni9kpwrp7a2";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.20-1-libdl.patch
+      ./patches/cnijfilter-3.40-4-libpng15.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng gtk2 pkg-config ];
+  };
+
+  cnijfilter_3_40 = mkDriverPackage [
+    { id = "356"; model = "mp250"; }
+    { id = "369"; model = "mp495"; }
+    { id = "370"; model = "mp280"; }
+    { id = "373"; model = "mg5100"; }
+    { id = "374"; model = "mg5200"; }
+    { id = "375"; model = "ip4800"; }
+    { id = "376"; model = "mg6100"; }
+    { id = "377"; model = "mg8100"; }
+  ] {
+    version = "3.40";
+    src = fetchurl {
+      url = "http://files.canon-europe.com/files/soft40245/software/cnijfilter-source-3.40-1.tar.gz";
+      sha256 = "0ylapgzwrc51vlilmw4zv210ws049745rqsf7v68m7hs975d8pd9";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.40-4-libpng15.patch
+      ./patches/cnijfilter-3.70-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.70-1-libdl.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng gtk2 pkg-config ];
+    hardeningDisable = [ "format" ];
+  };
+
+  cnijfilter_3_50 = mkDriverPackage [
+    { id = "380"; model = "mx360"; }
+    { id = "381"; model = "mx410"; }
+    { id = "382"; model = "mx420"; }
+    { id = "383"; model = "mx880"; }
+    { id = "384"; model = "ix6500"; }
+  ] {
+    version = "3.50";
+    src = fetchurl {
+      url = "http://files.canon-europe.com/files/soft40869/software/cnijfilter-source-3.50-1.tar.gz";
+      sha256 = "18la8cl928sxli9lfy6yrf8xm7xd62w0ld5zx70bzz3562nhpc73";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.20-4-libpng15.patch
+      ./patches/cnijfilter-3.70-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.70-1-libdl.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng gtk2 pkg-config ];
+    hardeningDisable = [ "format" ];
+  };
+
+  cnijfilter_3_60 = mkDriverPackage [
+    { id = "386"; model = "mg2100"; }
+    { id = "387"; model = "mg3100"; }
+    { id = "388"; model = "mg4100"; }
+    { id = "389"; model = "mg5300"; }
+    { id = "390"; model = "mg6200"; }
+    { id = "391"; model = "mg8200"; }
+    { id = "392"; model = "ip4900"; }
+    { id = "393"; model = "e500"; }
+  ] {
+    version = "3.60";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/8/0100003928/01/cnijfilter-source-3.60-1.tar.gz";
+      sha256 = "1pl9lhcq2zg7j40cys90pcr61gcjp6x20sh4v9sjv8xzmsh92kvy";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.20-4-libpng15.patch
+      ./patches/cnijfilter-3.70-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.70-1-libdl.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ popt libtiff libpng gtk2 pkg-config ];
+    hardeningDisable = [ "format" ];
+  };
+
+  cnijfilter_3_70 = mkDriverPackage [
+    { id = "303"; model = "ip100"; }
+    { id = "394"; model = "mx710"; }
+    { id = "395"; model = "mx890"; }
+    { id = "396"; model = "mx370"; }
+    { id = "397"; model = "mx430"; }
+    { id = "398"; model = "mx510"; }
+    { id = "399"; model = "e600"; }
+  ] {
+    version = "3.70";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/8/0100004118/01/cnijfilter-source-3.70-1.tar.gz";
+      sha256 = "1ghhpkvlccbgfhgwm8jjwhj69vp8y3bawgk38apsy4dv4qcizmbb";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.20-4-libpng15.patch
+      ./patches/cnijfilter-3.70-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.70-1-libdl.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.80-6-headers.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ gtk2 pkg-config popt libxml2 ];
+  };
+
   cnijfilter_3_80 = mkDriverPackage [
     { id = "401"; model = "mp230"; }
     { id = "402"; model = "mg2200"; }
@@ -45,4 +375,91 @@ in {
     ];
     buildInputs = [ gtk2 pkg-config popt libxml2 ];
   };
+
+  cnijfilter_3_90 = mkDriverPackage [
+    { id = "416"; model = "mx720"; }
+    { id = "417"; model = "mx920"; }
+    { id = "418"; model = "mx390"; }
+    { id = "419"; model = "mx450"; }
+    { id = "420"; model = "mx520"; }
+    { id = "421"; model = "e660"; }
+  ] {
+    version = "3.90";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/1/0100005171/01/cnijfilter-source-3.90-1.tar.gz";
+      sha256 = "0vykrvfgfc76wg3dmv9cj80jblqi3vibg8xv91kvisgzd78lsb2g";
+    };
+    patches = [
+      ./patches/cnijfilter-3.20-4-ppd.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-3.80-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.90-6-headers.patch
+      ./patches/cnijfilter-3.80-6-cups-1.6.patch
+      ./patches/cnijfilter-3.70-6-headers.patch
+      ./patches/cnijfilter-3.70-6-cups-1.6.patch
+    ];
+    buildInputs = [ gtk2 pkg-config popt libxml2 ];
+  };
+
+  cnijfilter_4_00 = mkDriverPackage [
+    { id = "423"; model = "mg7100"; }
+    { id = "424"; model = "mg6500"; }
+    { id = "425"; model = "mg6400"; }
+    { id = "426"; model = "mg5500"; }
+    { id = "427"; model = "mg3500"; }
+    { id = "428"; model = "mg2400"; }
+    { id = "429"; model = "mg2500"; }
+    { id = "430"; model = "p200"; }
+  ] {
+    version = "4.00";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/5/0100005515/01/cnijfilter-source-4.00-1.tar.gz";
+      sha256 = "1g02bmgw850qvhalyyayb1sziksrk2h542d0gjh15p947ixmc8pp";
+    };
+    patches = [
+      ./patches/cnijfilter-4.00-4-ppd.patch
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-4.00-1-libexec-backend.patch
+      ./patches/cnijfilter-4.00-1-libexec-cups.patch
+      ./patches/cnijfilter-4.00-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.90-6-headers.patch
+      ./patches/cnijfilter-3.80-6-cups-1.6.patch
+      ./patches/cnijfilter-4.00-6-headers.patch
+    ];
+    buildInputs = [ gtk2 pkg-config popt libxml2 libusb1 ];
+  };
+
+  cnijfilter_4_10 = mkDriverPackage [
+    { id = "431"; model = "ix6700"; }
+    { id = "432"; model = "ix6800"; }
+    { id = "433"; model = "ip2800"; }
+    { id = "434"; model = "mx470"; }
+    { id = "435"; model = "mx530"; }
+    { id = "436"; model = "ip8700"; }
+    { id = "437"; model = "e560"; }
+    { id = "438"; model = "e400"; }
+  ] {
+    version = "4.10";
+    src = fetchurl {
+      url = "http://gdlp01.c-wss.com/gds/8/0100005858/01/cnijfilter-source-4.10-1.tar.gz";
+      sha256 = "1665dza214r56aypp66931dhbnjxrfagnl3k5aqzxp44cvz3gzqc";
+    };
+    patches = [
+      ./patches/cnijfilter-3.70-1-libexec-cups.patch
+      ./patches/cnijfilter-3.70-1-libexec-backend.patch
+      ./patches/cnijfilter-4.00-1-libexec-backend.patch
+      ./patches/cnijfilter-4.00-1-libexec-cups.patch
+      ./patches/cnijfilter-4.00-4-ppd.patch
+      ./patches/cnijfilter-4.00-5-abi_x86_32.patch
+      ./patches/cnijfilter-3.80-1-cups-1.6.patch
+      ./patches/cnijfilter-3.90-6-headers.patch
+      ./patches/cnijfilter-3.80-6-cups-1.6.patch
+      ./patches/cnijfilter-4.00-6-headers.patch
+    ];
+    buildInputs = [ gtk2 pkg-config popt libxml2 libusb1 ];
+  };
 }
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh b/pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh
index 5b5590fadae1..53eb26f0b273 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/ecnij.sh
@@ -56,9 +56,9 @@ ecnij_pkg_setup()
 {
 	CNIJFILTER_SRC+=( libs pstocanonij )
 	PRINTER_SRC+=( cnijfilter )
-	CNIJFILTER_SRC+=( backend )
-	CNIJFILTER_SRC+=( backendnet )
-	(( ${PV:0:1} >= 3 )) || ( (( ${PV:0:1} == 2 )) && (( ${PV:2:2} >= 80 )) ) &&
+	(( ${PV:0:1} >= 4 )) || ( (( ${PV:0:1} == 3 )) && (( ${PV:2:2} >= 10 )) ) &&
+		CNIJFILTER_SRC+=( backendnet )
+	(( ${PV:0:1} >= 3 )) || ( (( ${PV:0:1} == 2 )) && (( ${PV:2:2} >= 60 )) ) &&
 		CNIJFILTER_SRC+=( backend )
 	CNIJFILTER_SRC+=( cngpij )
 	if (( ${PV:0:1} == 4 )); then
@@ -66,7 +66,8 @@ ecnij_pkg_setup()
 		PRINTER_SRC+=( cnijnpr )
 	else
 		PRINTER_SRC+=( lgmon cngpijmon )
-		PRINTER_SRC+=( cngpijmon/cnijnpr )
+		( (( ${PV:0:1} == 3 )) && (( ${PV:2:2} >= 10 )) ) &&
+			PRINTER_SRC+=( cngpijmon/cnijnpr )
 	fi
 
 	if (( ${PV:0:1} == 4 )); then
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix b/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix
index 79078fbe2d8d..d87d08b5a5fb 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/generic.nix
@@ -12,14 +12,14 @@
   glib,
 }:
 printers: { version, src, ... }@args:
-stdenv.mkDerivation ({
+stdenv.mkDerivation (args // {
   pname = "cnijfilter";
   nativeBuildInputs = [
     autoconf
     automake
     libtool
     glib.dev
-  ];
+  ] ++ (args.nativeBuildInputs or []);
 
   configurePhase = ''
     runHook preConfigure
@@ -27,6 +27,7 @@ stdenv.mkDerivation ({
     PRINTER_ID=(${stdenv.lib.escapeShellArgs (map (printer: printer.id) printers)})
     PRINTER_MODEL=(${stdenv.lib.escapeShellArgs (map (printer: printer.model) printers)})
     ecnij_pkg_setup
+    runHook postSetup
     ecnij_src_prepare
     ecnij_src_configure
     runHook postConfigure
@@ -62,4 +63,4 @@ stdenv.mkDerivation ({
   passthru = {
     inherit printers;
   };
-} // args)
\ No newline at end of file
+})
\ No newline at end of file
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch
new file mode 100644
index 000000000000..489391e18b9a
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch
@@ -0,0 +1,230 @@
+--- a/ppd/canonip4200.ppd	2006-03-06 10:36:49.000000000 +0100
++++ b/ppd/canonip4200.ppd	2006-08-29 09:13:00.000000000 +0200
+@@ -43,7 +43,7 @@
+ *cupsFilter: "application/vnd.cups-postscript 0 pstocanonij"
+ *cupsManualCopies: True
+ *cupsModelNumber: 260
+-*cupsVersion: 1.1
++*cupsVersion: 1.2
+ 
+ *MaxMediaWidth: "612"
+ *MaxMediaHeight: "1656"
+@@ -81,6 +81,26 @@
+ *PageSize creditcard/Credit Card 2.13x3.39in 54x86mm: "<</CNPageSizeName(creditcard)/PageSize[153 244]/ImagingBBox null>>setpagedevice"
+ *PageSize businesscard/Card 2.16x3.58in 55x91mm: "<</CNPageSizeName(businesscard)/PageSize[156 256]/ImagingBBox null>>setpagedevice"
+ *PageSize panorama/P 89x254mm: "<</CNPageSizeName(panorama)/PageSize[252 720]/ImagingBBox null>>setpagedevice"
++*PageSize Letter.bl/Letter borderless: "<</CNPageSizeName(letter)/PageSize[612 792]/ImagingBBox null>>setpagedevice"
++*PageSize Legal.bl/Legal borderless: "<</CNPageSizeName(legal)/PageSize[612 1008]/ImagingBBox null>>setpagedevice"
++*PageSize A5.bl/A5 borderless: "<</CNPageSizeName(a5)/PageSize[420 595]/ImagingBBox null>>setpagedevice"
++*PageSize A4.bl/A4 borderless: "<</CNPageSizeName(a4)/PageSize[595 842]/ImagingBBox null>>setpagedevic"
++*PageSize B5.bl/B5 borderless: "<</CNPageSizeName(b5)/PageSize[516 729]/ImagingBBox null>>setpagedevice"
++*PageSize 4X6.bl/4x6in borderless 101.6x152.4mm: "<</CNPageSizeName(4X6)/PageSize[288 432]/ImagingBBox null>>setpagedevice"
++*PageSize 4X8.bl/4x8in borderless 101.6x203.2mm: "<</CNPageSizeName(4X8)/PageSize[288 576]/ImagingBBox null>>setpagedevice"
++*PageSize 5X7.bl/5x7in borderless 127.0x177.8mm: "<</CNPageSizeName(5X7)/PageSize[360 504]/ImagingBBox null>>setpagedevice"
++*PageSize 8X10.bl/8x10in borderless 203.2x254.0mm: "<</CNPageSizeName(8X10)/PageSize[576 720]/ImagingBBox null>>setpagedevice"
++*PageSize l.bl/L borderless 89x127mm: "<</CNPageSizeName(l)/PageSize[252 360]/ImagingBBox null>>setpagedevice"
++*PageSize 2l.bl/2L borderless 127x178mm: "<</CNPageSizeName(2l)/PageSize[360 505]/ImagingBBox null>>setpagedevice"
++*PageSize postcard.bl/Hagaki borderless 100x148mm: "<</CNPageSizeName(postcard)/PageSize[283 420]/ImagingBBox null>>setpagedevice"
++*PageSize postdbl.bl/Hagaki 2 borderless 148x200mm: "<</CNPageSizeName(postdbl)/PageSize[567 420]/ImagingBBox null>>setpagedevice"
++*PageSize envelop10p.bl/Comm. Env. #10 borderless: "<</CNPageSizeName(envelop10p)/PageSize[297 684]/ImagingBBox null>>setpagedevice"
++*PageSize envelopdlp.bl/DL Env. borderless: "<</CNPageSizeName(envelopdlp)/PageSize[312 624]/ImagingBBox null>>setpagedevice"
++*PageSize envj4p.bl/Youkei 4 borderless 105.5x235mm: "<</CNPageSizeName(envj4p)/PageSize[298 666]/ImagingBBox null>>setpagedevice"
++*PageSize envj6p.bl/Youkei 6 borderless 98x190mm: "<</CNPageSizeName(envj6p)/PageSize[278 539]/ImagingBBox null>>setpagedevice"
++*PageSize creditcard.bl/Credit Card borderless 2.13x3.39in 54x86mm: "<</CNPageSizeName(creditcard)/PageSize[153 244]/ImagingBBox null>>setpagedevice"
++*PageSize businesscard.bl/Card borderless 2.16x3.58in 55x91mm: "<</CNPageSizeName(businesscard)/PageSize[156 256]/ImagingBBox null>>setpagedevice"
++*PageSize panorama.bl/P borderless 89x254mm: "<</CNPageSizeName(panorama)/PageSize[252 720]/ImagingBBox null>>setpagedevice"
+ *CloseUI: *PageSize
+ 
+ *OpenUI *PageRegion: PickOne
+@@ -105,6 +125,26 @@
+ *PageRegion creditcard/Credit Card 2.13x3.39in 54x86mm: "<</CNPageSizeName(creditcard)/PageSize[153 244]/ImagingBBox null>>setpagedevice"
+ *PageRegion businesscard/Card 2.16x3.58in 55x91mm: "<</CNPageSizeName(businesscard)/PageSize[156 256]/ImagingBBox null>>setpagedevice"
+ *PageRegion panorama/P 89x254mm: "<</CNPageSizeName(panorama)/PageSize[252 720]/ImagingBBox null>>setpagedevice"
++*PageRegion Letter.bl/Letter borderless: "<</CNPageSizeName(letter)/PageSize[612 792]/ImagingBBox null>>setpagedevice"
++*PageRegion Legal.bl/Legal borderless: "<</CNPageSizeName(legal)/PageSize[612 1008]/ImagingBBox null>>setpagedevice"
++*PageRegion A5.bl/A5 borderless: "<</CNPageSizeName(a5)/PageSize[420 595]/ImagingBBox null>>setpagedevice"
++*PageRegion A4.bl/A4 borderless: "<</CNPageSizeName(a4)/PageSize[595 842]/ImagingBBox null>>setpagedevice"
++*PageRegion B5.bl/B5 borderless: "<</CNPageSizeName(b5)/PageSize[516 729]/ImagingBBox null>>setpagedevice"
++*PageRegion 4X6.bl/4x6in borderless 101.6x152.4mm: "<</CNPageSizeName(4X6)/PageSize[288 432]/ImagingBBox null>>setpagedevice"
++*PageRegion 4X8.bl/4x8in borderless 101.6x203.2mm: "<</CNPageSizeName(4X8)/PageSize[288 576]/ImagingBBox null>>setpagedevice"
++*PageRegion 5X7.bl/5x7in borderless 127.0x177.8mm: "<</CNPageSizeName(5X7)/PageSize[360 504]/ImagingBBox null>>setpagedevice"
++*PageRegion 8X10.bl/8x10in borderless 203.2x254.0mm: "<</CNPageSizeName(8X10)/PageSize[576 720]/ImagingBBox null>>setpagedevice"
++*PageRegion l.bl/L borderless 89x127mm: "<</CNPageSizeName(l)/PageSize[252 360]/ImagingBBox null>>setpagedevice"
++*PageRegion 2l.bl/2L borderless 127x178mm: "<</CNPageSizeName(2l)/PageSize[360 505]/ImagingBBox null>>setpagedevice"
++*PageRegion postcard.bl/Hagaki borderless 100x148mm: "<</CNPageSizeName(postcard)/PageSize[283 420]/ImagingBBox null>>setpagedevice"
++*PageRegion postdbl.bl/Hagaki 2 borderless 148x200mm: "<</CNPageSizeName(postdbl)/PageSize[567 420]/ImagingBBox null>>setpagedevice"
++*PageRegion envelop10p.bl/Comm. Env. #10 borderless: "<</CNPageSizeName(envelop10p)/PageSize[297 684]/ImagingBBox null>>setpagedevice"
++*PageRegion envelopdlp.bl/DL Env. borderless: "<</CNPageSizeName(envelopdlp)/PageSize[312 624]/ImagingBBox null>>setpagedevice"
++*PageRegion envj4p.bl/Youkei 4 borderless 105.5x235mm: "<</CNPageSizeName(envj4p)/PageSize[298 666]/ImagingBBox null>>setpagedevice"
++*PageRegion envj6p.bl/Youkei 6 borderless 98x190mm: "<</CNPageSizeName(envj6p)/PageSize[278 539]/ImagingBBox null>>setpagedevice"
++*PageRegion creditcard.bl/Credit Card borderless 2.13x3.39in 54x86mm: "<</CNPageSizeName(creditcard)/PageSize[153 244]/ImagingBBox null>>setpagedevice"
++*PageRegion businesscard.bl/Card borderless 2.16x3.58in 55x91mm: "<</CNPageSizeName(businesscard)/PageSize[156 256]/ImagingBBox null>>setpagedevice"
++*PageRegion panorama.bl/P borderless 89x254mm: "<</CNPageSizeName(panorama)/PageSize[252 720]/ImagingBBox null>>setpagedevice"
+ *CloseUI: *PageRegion
+ 
+ *OpenUI *MediaType/Media Type: PickOne
+@@ -141,8 +181,109 @@
+ *OpenUI *Resolution/Output Resolution: PickOne
+ *DefaultResolution: 600
+ *Resolution 600/600 dpi: "<</HWResolution[600 600]>>setpagedevice"
++*Resolution 1200/1200 dpi: "<</HWResolution[1200 1200]>>setpagedevice"
++*Resolution 2400/2400 dpi: "<</HWResolution[2400 2400]>>setpagedevice"
+ *CloseUI: *Resolution
+ 
++*OpenUI *CNQuality/Quality: PickOne
++*DefaultCNQuality: 2
++*CNQuality 2/High: "2"
++*CNQuality 3/Normal: "3"
++*CNQuality 4/Standard: "4"
++*CNQuality 5/Economy: "5"
++*CloseUI: *CNQuality
++
++*OpenUI *CNGamma/Gamma Adjustment: PickOne
++*DefaultCNGamma: 1.8
++*CNGamma 1.4/1.4: "<</CNGamma(1.4)>>setpagedevice"
++*CNGamma 1.8/1.8: "<</CNGamma(1.8)>>setpagedevice"
++*CNGamma 2.2/2.2: "<</CNGamma(2.2)>>setpagedevice"
++*CloseUI: *CNRenderIntent
++
++*OpenGroup: Color Adjustment
++
++*OpenUI *ColorModel/Color Model: PickOne
++*DefaultColorModel: rgb
++*ColorModel rgb/RGB: "<</cupsColorOrder 0/cupsColorSpace 1/cupsCompression 0/cupsBitsPerColor 8>>setpagedevice"
++*CloseUI: *ColorModel
++
++*OpenUI *CNBalanceC/Balance Cyan: PickOne
++*DefaultCNBalanceC: 0
++*CNBalanceC -50/-50: "<</CNBalanceC(-50)>>setpagedevice"
++*CNBalanceC -40/-40: "<</CNBalanceC(-40)>>setpagedevice"
++*CNBalanceC -30/-30: "<</CNBalanceC(-30)>>setpagedevice"
++*CNBalanceC -20/-20: "<</CNBalanceC(-20)>>setpagedevice"
++*CNBalanceC -10/-10: "<</CNBalanceC(-10)>>setpagedevice"
++*CNBalanceC 0/0: "<</CNBalanceC(0)>>setpagedevice"
++*CNBalanceC 10/10: "<</CNBalanceC(10)>>setpagedevice"
++*CNBalanceC 20/20: "<</CNBalanceC(20)>>setpagedevice"
++*CNBalanceC 30/30: "<</CNBalanceC(30)>>setpagedevice"
++*CNBalanceC 40/40: "<</CNBalanceC(40)>>setpagedevice"
++*CNBalanceC 50/50: "<</CNBalanceC(50)>>setpagedevice"
++*CloseUI: *CNBalanceC
++
++*OpenUI *CNBalanceM/Balance Magenta: PickOne
++*DefaultCNBalanceM: 0
++*CNBalanceM -50/-50: "<</CNBalanceM(-50)>>setpagedevice"
++*CNBalanceM -40/-40: "<</CNBalanceM(-40)>>setpagedevice"
++*CNBalanceM -30/-30: "<</CNBalanceM(-30)>>setpagedevice"
++*CNBalanceM -20/-20: "<</CNBalanceM(-20)>>setpagedevice"
++*CNBalanceM -10/-10: "<</CNBalanceM(-10)>>setpagedevice"
++*CNBalanceM 0/0: "<</CNBalanceM(0)>>setpagedevice"
++*CNBalanceM 10/10: "<</CNBalanceM(10)>>setpagedevice"
++*CNBalanceM 20/20: "<</CNBalanceM(20)>>setpagedevice"
++*CNBalanceM 30/30: "<</CNBalanceM(30)>>setpagedevice"
++*CNBalanceM 40/40: "<</CNBalanceM(40)>>setpagedevice"
++*CNBalanceM 50/50: "<</CNBalanceM(50)>>setpagedevice"
++*CloseUI: *CNBalanceM
++
++*OpenUI *CNBalanceY/Balance Yellow: PickOne
++*DefaultCNBalanceY: 0
++*CNBalanceY -50/-50: "<</CNBalanceY(-50)>>setpagedevice"
++*CNBalanceY -40/-40: "<</CNBalanceY(-40)>>setpagedevice"
++*CNBalanceY -30/-30: "<</CNBalanceY(-30)>>setpagedevice"
++*CNBalanceY -20/-20: "<</CNBalanceY(-20)>>setpagedevice"
++*CNBalanceY -10/-10: "<</CNBalanceY(-10)>>setpagedevice"
++*CNBalanceY 0/0: "<</CNBalanceY(0)>>setpagedevice"
++*CNBalanceY 10/10: "<</CNBalanceY(10)>>setpagedevice"
++*CNBalanceY 20/20: "<</CNBalanceY(20)>>setpagedevice"
++*CNBalanceY 30/30: "<</CNBalanceY(30)>>setpagedevice"
++*CNBalanceY 40/40: "<</CNBalanceY(40)>>setpagedevice"
++*CNBalanceY 50/50: "<</CNBalanceY(50)>>setpagedevice"
++*CloseUI: *CNBalanceY
++
++*OpenUI *CNBalanceK/Balance Black: PickOne
++*DefaultCNBalanceK: 0
++*CNBalanceK -50/-50: "<</CNBalanceK(-50)>>setpagedevice"
++*CNBalanceK -40/-40: "<</CNBalanceK(-40)>>setpagedevice"
++*CNBalanceK -30/-30: "<</CNBalanceK(-30)>>setpagedevice"
++*CNBalanceK -20/-20: "<</CNBalanceK(-20)>>setpagedevice"
++*CNBalanceK -10/-10: "<</CNBalanceK(-10)>>setpagedevice"
++*CNBalanceK 0/0: "<</CNBalanceK(0)>>setpagedevice"
++*CNBalanceK 10/10: "<</CNBalanceK(10)>>setpagedevice"
++*CNBalanceK 20/20: "<</CNBalanceK(20)>>setpagedevice"
++*CNBalanceK 30/30: "<</CNBalanceK(30)>>setpagedevice"
++*CNBalanceK 40/40: "<</CNBalanceK(40)>>setpagedevice"
++*CNBalanceK 50/50: "<</CNBalanceK(50)>>setpagedevice"
++*CloseUI: *CNBalanceK
++
++*OpenUI *CNDensity/Density: PickOne
++*DefaultCNDensity: 0
++*CNDensity -50/-50: "<</CNDensity(-50)>>setpagedevice"
++*CNDensity -40/-40: "<</CNDensity(-40)>>setpagedevice"
++*CNDensity -30/-30: "<</CNDensity(-30)>>setpagedevice"
++*CNDensity -20/-20: "<</CNDensity(-20)>>setpagedevice"
++*CNDensity -10/-10: "<</CNDensity(-10)>>setpagedevice"
++*CNDensity 0/0: "<</CNDensity(0)>>setpagedevice"
++*CNDensity 10/10: "<</CNDensity(10)>>setpagedevice"
++*CNDensity 20/20: "<</CNDensity(20)>>setpagedevice"
++*CNDensity 30/30: "<</CNDensity(30)>>setpagedevice"
++*CNDensity 40/40: "<</CNDensity(40)>>setpagedevice"
++*CNDensity 50/50: "<</CNDensity(50)>>setpagedevice"
++*CloseUI: *CNDensity
++
++*CloseGroup: Color Adjustment
++
+ *OpenUI *ColorModel/Color Model: PickOne
+ *DefaultColorModel: rgb
+ *ColorModel rgb/RGB: "<</cupsColorOrder 0/cupsColorSpace 1/cupsCompression 0/cupsBitsPerColor 8>>setpagedevice"
+@@ -169,6 +310,26 @@
+ *ImageableArea creditcard: "9.64 14.17 143.43 235.28"
+ *ImageableArea businesscard: "9.64 14.17 146.27 249.45"
+ *ImageableArea panorama: "9.64 14.17 242.65 711.50"
++*ImageableArea Letter.bl: "0 0 612 792"
++*ImageableArea Legal.bl: "0 0 612 1008"
++*ImageableArea A5.bl: "0 0 420 595"
++*ImageableArea A4.bl: "0 0 595 842"
++*ImageableArea B5.bl: "0 0 516 729"
++*ImageableArea 4X6.bl: "0 0 288 432"
++*ImageableArea 4X8.bl: "0 0 288 576"
++*ImageableArea 5X7.bl: "0 0 360 504"
++*ImageableArea 8X10.bl: "0 0 576 720"
++*ImageableArea l.bl: "0 0 252 360"
++*ImageableArea 2l.bl: "0 0 360 505"
++*ImageableArea postcard.bl: "0 0 283 420"
++*ImageableArea postdbl.bl: "0 0 567 420"
++*ImageableArea envelop10p.bl: "0 0 297 684"
++*ImageableArea envelopdlp.bl: "0 0 312 624"
++*ImageableArea envj4p.bl: "0 0 298 666"
++*ImageableArea envj6p.bl: "0 0 278 539"
++*ImageableArea creditcard.bl: "0 0 153 244"
++*ImageableArea businesscard.bl: "0 0 156 28"
++*ImageableArea panorama.bl: "0 0 252 720"
+ 
+ *DefaultPaperDimension: A4
+ *PaperDimension Letter: "612 792"
+@@ -191,6 +352,26 @@
+ *PaperDimension creditcard: "153 244"
+ *PaperDimension businesscard: "156 258"
+ *PaperDimension panorama: "252 720"
++*PaperDimension Letter.bl: "612 792"
++*PaperDimension Legal.bl: "612 1008"
++*PaperDimension A5.bl: "420 595"
++*PaperDimension A4.bl: "595 842"
++*PaperDimension B5.bl: "516 729"
++*PaperDimension 4X6.bl: "288 432"
++*PaperDimension 4X8.bl: "288 576"
++*PaperDimension 5X7.bl: "360 504"
++*PaperDimension 8X10.bl: "576 720"
++*PaperDimension l.bl: "252 360"
++*PaperDimension 2l.bl: "360 505"
++*PaperDimension postcard.bl: "283 420"
++*PaperDimension postdbl.bl: "567 420"
++*PaperDimension envelop10p.bl: "297 684"
++*PaperDimension envelopdlp.bl: "312 624"
++*PaperDimension envj4p.bl: "298 666"
++*PaperDimension envj6p.bl: "278 539"
++*PaperDimension creditcard.bl: "153 244"
++*PaperDimension businesscard.bl: "156 258"
++*PaperDimension panorama.bl: "252 720"
+ 
+ *%CNPpdToOptKey PageSize       --papersize
+ *%CNPpdToOptKey MediaType      --media
+
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch.bz2 b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-canonip4200.ppd.patch.bz2
deleted file mode 100644
index a5bb1a080f7afd3867f78b4bbc9f46d53f13cf6b..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 2265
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

diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch
index 896201dd17b4..4b9d4ef6fcd6 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-png_jmpbuf-fix.patch
@@ -1,5 +1,5 @@
---- cnijfilter/src/bjfimage.c	2016-11-13 13:02:19.551827947 +0100
-+++ cnijfilter/src/bjfimage.c	2016-11-13 13:03:16.602826925 +0100
+--- a/cnijfilter/src/bjfimage.c	2016-11-13 13:02:19.551827947 +0100
++++ b/cnijfilter/src/bjfimage.c	2016-11-13 13:03:16.602826925 +0100
 @@ -1575,7 +1575,7 @@
  		goto onErr;
  	}
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch
index 04bd316964cc..add431101203 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.60-1-pstocanonij.patch
@@ -1,5 +1,5 @@
---- pstocanonij/filter/pstocanonij.c	2006-03-06 09:47:40.000000000 +0100
-+++ pstocanonij/filter/pstocanonij.c	2006-08-29 09:01:56.000000000 +0200
+--- a/pstocanonij/filter/pstocanonij.c	2006-03-06 09:47:40.000000000 +0100
++++ b/pstocanonij/filter/pstocanonij.c	2006-08-29 09:01:56.000000000 +0200
 @@ -701,13 +701,14 @@
  			}
  			else
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
index f7e7f37b3d34..d68a5338b7da 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-2.70-1-png_jmpbuf-fix.patch
@@ -1,5 +1,5 @@
---- cnijfilter/src/bjfimage.c	2006-10-30 18:48:59.000000000 -0600
-+++ cnijfilter/src/bjfimage.c	2011-11-01 09:46:06.000000000 -0500
+--- a/cnijfilter/src/bjfimage.c	2006-10-30 18:48:59.000000000 -0600
++++ b/cnijfilter/src/bjfimage.c	2011-11-01 09:46:06.000000000 -0500
 @@ -1575,7 +1575,7 @@
  		goto onErr;
  	}
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch
index 5134db296097..bca36346066e 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.00-6-cups-1.6.patch
@@ -1,5 +1,5 @@
---- cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:24:56.544741952 +0100
-+++ cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:30:31.112735961 +0100
+--- a/cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:24:56.544741952 +0100
++++ b/cngpijmon/src/bjcupsmon_cups.c	2016-11-13 01:30:31.112735961 +0100
 @@ -214,8 +215,8 @@
  	else {
  		pRequest = ippNew();
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch
index 5d8e4844bb12..558f8f6ad9e1 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-1-libdl.patch
@@ -1,5 +1,5 @@
---- cngpijmon/cnijnpr/cnijnpr/Makefile.am	2016-11-13 01:57:23.494707086 +0100
-+++ cngpijmon/cnijnpr/cnijnpr/Makefile.am	2016-11-13 01:57:37.183706841 +0100
+--- a/cngpijmon/cnijnpr/cnijnpr/Makefile.am	2016-11-13 01:57:23.494707086 +0100
++++ b/cngpijmon/cnijnpr/cnijnpr/Makefile.am	2016-11-13 01:57:37.183706841 +0100
 @@ -5,7 +5,7 @@
  cnijnpr_SOURCES=\
  	cnijnpr.c
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch
index eddd004614bb..17a33ce03577 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-3.70-5-abi_x86_32.patch
@@ -1,5 +1,5 @@
---- backendnet/configure.in	2014-08-11 08:38:46.034984462 +0200
-+++ backendnet/configure.in	2014-08-11 08:35:42.902985813 +0200
+--- a/backendnet/configure.in	2014-08-11 08:38:46.034984462 +0200
++++ b/backendnet/configure.in	2014-08-11 08:35:42.902985813 +0200
 @@ -19,7 +19,11 @@
  AC_DEFINE_UNQUOTED(BJLIB_PATH, "$enable_libpath")
  AC_SUBST(BJLIB_PATH)
@@ -13,8 +13,8 @@
  AC_SUBST(ARC)
  
  # Checks for programs.
---- cnijfilter/configure.in	2014-08-11 08:39:44.426984031 +0200
-+++ cnijfilter/configure.in	2014-08-11 08:35:19.788985984 +0200
+--- a/cnijfilter/configure.in	2014-08-11 08:39:44.426984031 +0200
++++ b/cnijfilter/configure.in	2014-08-11 08:35:19.788985984 +0200
 @@ -43,7 +43,11 @@
  esac
  AC_SUBST(CNCL_LIB_ID)
@@ -28,8 +28,8 @@
  AC_SUBST(ARC)
  
  AC_PROG_CC
---- cngpijmon/cnijnpr/configure.in	2014-08-11 08:41:12.712983380 +0200
-+++ cngpijmon/cnijnpr/configure.in	2014-08-11 08:40:44.354983589 +0200
+--- a/cngpijmon/cnijnpr/configure.in	2014-08-11 08:41:12.712983380 +0200
++++ b/cngpijmon/cnijnpr/configure.in	2014-08-11 08:40:44.354983589 +0200
 @@ -37,7 +37,11 @@
  
  CFLAGS="-O2"
@@ -43,8 +43,8 @@
  AC_SUBST(ARC)
  
  AC_OUTPUT(Makefile
---- lgmon/configure.in	2014-08-11 08:41:56.070983060 +0200
-+++ lgmon/configure.in	2014-08-11 08:34:47.338986223 +0200
+--- a/lgmon/configure.in	2014-08-11 08:41:56.070983060 +0200
++++ b/lgmon/configure.in	2014-08-11 08:34:47.338986223 +0200
 @@ -37,7 +37,11 @@
  esac
  AC_SUBST(CNCL_LIB_ID)
@@ -58,8 +58,8 @@
  AC_SUBST(ARC)
  
  AC_PROG_CC
---- printui/configure.in	2014-08-11 08:33:40.208986718 +0200
-+++ printui/configure.in	2014-08-11 08:27:46.788989326 +0200
+--- a/printui/configure.in	2014-08-11 08:33:40.208986718 +0200
++++ b/printui/configure.in	2014-08-11 08:27:46.788989326 +0200
 @@ -97,7 +97,11 @@
  XML2_CFLAGS=`xml2-config --cflags`
  AC_SUBST(XML2_CFLAGS)
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch
index f55e79a24c9f..74cf98cdd849 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-backend.patch
@@ -1,5 +1,5 @@
---- cnijbe/src/Makefile.am	2014-08-08 22:40:21.697967931 +0200
-+++ cnijbe/src/Makefile.am	2014-08-08 22:41:44.972967317 +0200
+--- a/cnijbe/src/Makefile.am	2014-08-08 22:40:21.697967931 +0200
++++ b/cnijbe/src/Makefile.am	2014-08-08 22:41:44.972967317 +0200
 @@ -1,6 +1,6 @@
  ## Process this file with automake to produce Makefile.in
  
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch
index 1c04c49fc45c..b408f6929618 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-1-libexec-cups.patch
@@ -1,5 +1,5 @@
---- cmdtocanonij/filter/Makefile.am	2012-12-21 17:27:54.370964561 +0100
-+++ cmdtocanonij/filter/Makefile.am	2012-12-21 18:22:48.804097963 +0100
+--- a/cmdtocanonij/filter/Makefile.am	2012-12-21 17:27:54.370964561 +0100
++++ b/cmdtocanonij/filter/Makefile.am	2012-12-21 18:22:48.804097963 +0100
 @@ -1,4 +1,4 @@
 -filterdir=$(libdir)/cups/filter
 +filterdir=$(libexecdir)/cups/filter
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch
index bbd0dcb152dd..b10d7efb86ed 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-4-ppd.patch
@@ -1,5 +1,5 @@
---- backend/src/cnij_backend_common.c	2016-11-13 00:08:34.600824006 +0100
-+++ backend/src/cnij_backend_common.c	2016-11-13 00:08:52.037823694 +0100
+--- a/backend/src/cnij_backend_common.c	2016-11-13 00:08:34.600824006 +0100
++++ b/backend/src/cnij_backend_common.c	2016-11-13 00:08:52.037823694 +0100
 @@ -37,6 +37,7 @@
  // CUPS Header
  #include <cups/cups.h>
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch
index d3b00f528098..58cea34778a8 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-5-abi_x86_32.patch
@@ -1,5 +1,5 @@
---- backendnet/configure.in	2014-08-11 08:38:46.034984462 +0200
-+++ backendnet/configure.in	2014-08-11 08:35:42.902985813 +0200
+--- a/backendnet/configure.in	2014-08-11 08:38:46.034984462 +0200
++++ b/backendnet/configure.in	2014-08-11 08:35:42.902985813 +0200
 @@ -19,7 +19,11 @@
  AC_DEFINE_UNQUOTED(BJLIB_PATH, "$enable_libpath")
  AC_SUBST(BJLIB_PATH)
@@ -13,8 +13,8 @@
  AC_SUBST(ARC)
  
  # Checks for programs.
---- cnijfilter/configure.in	2014-08-11 08:39:44.426984031 +0200
-+++ cnijfilter/configure.in	2014-08-11 08:35:19.788985984 +0200
+--- a/cnijfilter/configure.in	2014-08-11 08:39:44.426984031 +0200
++++ b/cnijfilter/configure.in	2014-08-11 08:35:19.788985984 +0200
 @@ -43,7 +43,11 @@
  esac
  AC_SUBST(CNCL_LIB_ID)
@@ -28,8 +28,8 @@
  AC_SUBST(ARC)
  
  AC_PROG_CC
---- cnijnpr/configure.in	2014-08-11 08:41:12.712983380 +0200
-+++ cnijnpr/configure.in	2014-08-11 08:40:44.354983589 +0200
+--- a/cnijnpr/configure.in	2014-08-11 08:41:12.712983380 +0200
++++ b/cnijnpr/configure.in	2014-08-11 08:40:44.354983589 +0200
 @@ -37,7 +37,11 @@
  
  CFLAGS="-O2"
diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch
index 824892d2a9a0..0c269ec14b35 100644
--- a/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch
+++ b/pkgs/misc/cups/drivers/cnijfilter-common/patches/cnijfilter-4.00-6-headers.patch
@@ -1,5 +1,5 @@
---- cnijnpr/src/cnijnpr.c	2016-11-13 21:51:33.844977618 +0100
-+++ cnijnpr/src/cnijnpr.c	2016-11-13 21:52:03.129977094 +0100
+--- a/cnijnpr/src/cnijnpr.c	2016-11-13 21:51:33.844977618 +0100
++++ b/cnijnpr/src/cnijnpr.c	2016-11-13 21:52:03.129977094 +0100
 @@ -34,6 +34,8 @@
  #include <sys/ioctl.h>
  #include <net/if.h>
