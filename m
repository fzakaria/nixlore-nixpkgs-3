From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbtools: init at 38.69
Date: Sat, 05 Oct 2019 12:31:32 +0000
Message-ID: <70458.patch.9eb6a0684913@nixpkgs.nixlore.dev>
In-Reply-To: <70458@nixpkgs.nixlore.dev>
References: <70458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70458/commits/9eb6a068491364e23e729f62fd59eb65d0b67314
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/bbtools/builder.sh        | 45 +++++++++++++++++++
 .../science/biology/bbtools/default.nix       | 24 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 71 insertions(+)
 create mode 100755 pkgs/applications/science/biology/bbtools/builder.sh
 create mode 100644 pkgs/applications/science/biology/bbtools/default.nix

diff --git a/pkgs/applications/science/biology/bbtools/builder.sh b/pkgs/applications/science/biology/bbtools/builder.sh
new file mode 100755
index 000000000000..1ca6c2ebe38f
--- /dev/null
+++ b/pkgs/applications/science/biology/bbtools/builder.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env bash
+
+source $stdenv/setup
+
+checkPhase() {
+    echo "Testing bbtools - wrappers"
+    echo "> Testing bbmap"
+    $out/bin/bbmap.sh --version 2>&1
+    $out/bin/bbmap.sh --version 2>&1 | grep "BBMap"
+    echo "> Testing bbmerge"
+    $out/bin/bbmerge.sh --version 2>&1
+    $out/bin/bbmerge.sh --version 2>&1 | grep "BBMerge"
+    echo "> Testing bbduk"
+    $out/bin/bbduk.sh --version 2>&1
+    $out/bin/bbduk.sh --version 2>&1 | grep "BBDuk"
+    echo "> Testing bbmask"
+    $out/bin/bbmask.sh --version 2>&1
+    $out/bin/bbmask.sh --version 2>&1 | grep "BBMask"
+    echo "> Testing bbnorm"
+    $out/bin/bbnorm.sh --version 2>&1
+    $out/bin/bbnorm.sh --version 2>&1 | grep "Norm"
+
+    echo "Testing java usability"
+    $out/bin/bbmerge.sh in=$out/bin/resources/sample1.fq.gz out=/dev/null
+
+    echo "Testing python usability"
+    echo "... skipped"
+    # FIXME Disabled as this code depends on mpld3 which is not yet available in nixpkgs
+    #$out/bin/readqc.sh in=$out/bin/resources/sample1.fq.gz  out=/dev/null
+
+}
+
+installPhase() {
+    mkdir -p $out/bin
+    cp -r * $out/bin
+}
+
+fixupPhase() {
+    patchShebangs *.sh
+
+    # Check phase is skipped due to lack of a makefile but we still want to run the tests anyway
+    checkPhase
+}
+
+genericBuild
diff --git a/pkgs/applications/science/biology/bbtools/default.nix b/pkgs/applications/science/biology/bbtools/default.nix
new file mode 100644
index 000000000000..7b3286aee2f9
--- /dev/null
+++ b/pkgs/applications/science/biology/bbtools/default.nix
@@ -0,0 +1,24 @@
+{stdenv, fetchurl, python, jre, python27Packages }:
+
+stdenv.mkDerivation rec {
+  version = "38.69";
+  name = "bbtools-${version}";
+  src = fetchurl {
+    url = "mirror://sourceforge/bbmap/BBMap_${version}.tar.gz";
+    sha256 = "00gzilb82rhgmwagcqp84d2kqqzm5lc15952xifzm82vszw4zkbj";
+  };
+  propagatedBuildInputs = with python27Packages; [ python jre matplotlib ]; # missing mpld3
+
+  builder = ./builder.sh;
+
+  meta = with stdenv.lib; {
+    description     = "Various bioinformatic tools including BBMap a short-read mapper";
+    longDescription = ''
+      BBTools is a series of Java programs, which includes BBMap a short-read mapper for DNA and RNA-seq data.
+    '';
+    license   = licenses.bsd3;
+    homepage  = "https://jgi.doe.gov/data-and-tools/bbtools/";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ unode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ef74dc142e6..7c4d2d37fa6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22958,6 +22958,8 @@ in
     stdenv = gcc49Stdenv;
   };
 
+  bbtools = callPackage ../applications/science/biology/bbtools { };
+
   bedtools = callPackage ../applications/science/biology/bedtools { };
 
   bcftools = callPackage ../applications/science/biology/bcftools { };
