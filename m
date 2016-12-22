From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugzilla: initial work not yet working, but close
Date: Thu, 22 Dec 2016 12:29:46 +0000
Message-ID: <21355.patch.2f8aa6c5ea1e@nixpkgs.nixlore.dev>
In-Reply-To: <21355@nixpkgs.nixlore.dev>
References: <21355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21355/commits/2f8aa6c5ea1eafd8289348c4055622c682244c88
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bugzilla/default.nix | 78 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/servers/bugzilla/default.nix

diff --git a/pkgs/servers/bugzilla/default.nix b/pkgs/servers/bugzilla/default.nix
new file mode 100644
index 000000000000..38c39d3c778a
--- /dev/null
+++ b/pkgs/servers/bugzilla/default.nix
@@ -0,0 +1,78 @@
+{ stdenv, fetchurl, fetchzip, fetchFromGitHub, perl
+, openssl
+, expat
+, mysql
+, gd
+, unzip
+, pkgconfig
+, gmp
+, pari
+}:
+
+let
+  bmoRev = "78eac2241f5b7e701b2c7b62a0ec0b8272495cca";
+  pariSrc = fetchurl {
+    url = "http://s3.amazonaws.com/moz-devservices-bmocartons/third-party/pari-2.1.7.tgz";
+    sha256 = "1yjml5z1qdn258qh6329v7vib2gyx6q2np0s5ybci0rhmz6z4hli";
+  };
+in stdenv.mkDerivation {
+  name = "bugzilla-XXX";
+  srcs = [
+    (fetchurl {
+      url = "https://moz-devservices-bmocartons.s3.amazonaws.com/bmo22/vendor.tar.gz";
+      sha256 = "0aqh9wmz6kbab0iwccp9fwfrkd28gcq3f284hhxaa36d28rz11x4";
+    })
+    (fetchFromGitHub {
+      owner = "mozilla-bteam";
+      repo = "bmo";
+      rev = bmoRev;
+      sha256 = "1hh20p1wmqgkyx95dhgi3bh1nfjfc7d802i2238g6rczg76lxjab";
+    })
+  ];
+  buildInputs = [
+    perl
+    unzip
+    pkgconfig
+    openssl
+    openssl.dev
+    expat
+    expat.dev
+    mysql
+    gd
+    gd.dev
+    gmp
+    gmp.dev
+    pari
+  ];
+  sourceRoot = ".";
+  buildPhase = ''
+    export PERL_CPANM_HOME=`pwd`/.cpanm;
+
+    mkdir -p tmp;
+    cp -R bmo-${bmoRev}-src/* tmp/;
+    cp -R bmo22/cpanfile* tmp/;
+    cp -R bmo22/vendor tmp/;
+
+    mkdir -p $PERL_CPANM_HOME/work;
+    cp ${pariSrc} $PERL_CPANM_HOME/work/pari-2.1.7.tgz;
+
+    mkdir openssl;
+    ln -s ${openssl.out}/lib openssl;
+    ln -s ${openssl.bin}/bin openssl;
+    ln -s ${openssl.dev}/include openssl;
+    export OPENSSL_PREFIX=$(realpath openssl);
+    export EXPATLIBPATH=${expat.out}/lib;
+    export EXPATINCPATH=${expat.dev}/include;
+
+    pushd tmp;
+    perl vendor/bin/carton install --deployment --cached;
+    PERL5LIB="$PERL5LIB:$PWD/local/lib/perl5" perl -MXML::SAX -e "XML::SAX->add_parser(q(XML::SAX::PurePerl))->save_parsers()"
+    popd;
+  '';
+
+  installPhase = ''
+   mkdir $out
+   cp -R tmp/local/* $out/
+  '';
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a980ab663876..9f7073ba800d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6751,6 +6751,8 @@ in
 
   buddy = callPackage ../development/libraries/buddy { };
 
+  bugzilla = callPackage ../servers/bugzilla { };
+
   bwidget = callPackage ../development/libraries/bwidget { };
 
   c-ares = callPackage ../development/libraries/c-ares {
