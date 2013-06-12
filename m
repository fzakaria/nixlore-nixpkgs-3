From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Add slic3r package
Date: Wed, 12 Jun 2013 20:09:29 +0000
Message-ID: <614.patch.ce3de9942aea@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614/commits/ce3de9942aeab414460de8d5da7b33613392e57a
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently uses perl 5.16 which throws a warning.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/misc/slic3r/default.nix | 47 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/misc/slic3r/default.nix

diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
new file mode 100644
index 000000000000..71c31901eab3
--- /dev/null
+++ b/pkgs/applications/misc/slic3r/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, buildPerlPackage, fetchgit, perl, perlPackages, makeWrapper }:
+
+let
+  perlInputs = with perlPackages; [
+    BoostGeometryUtils
+    EncodeLocale
+    IOStringy
+    MathClipper
+    MathConvexHullMonotoneChain
+    MathGeometryVoronoi
+    MathGeometryVoronoi
+    MathPlanePath
+    Moo
+  ];
+in
+stdenv.mkDerivation {
+  name = "slic3r-0.9.9";
+
+  src = fetchgit {
+    url = "git://github.com/alexrj/Slic3r";
+    rev = "0.9.9";
+    sha256 = "ebef71283189df82ca0acc69a42ec7b3d54703e900f25366196b81df2d2fe718";
+  };
+
+  buildInputs = [
+    perl
+    makeWrapper
+  ] ++ perlInputs;
+
+  buildPhase = ''
+    ${perl}/bin/perl Build.PL
+  '';
+
+  installPhase = ''
+    mkdir -vp $out/bin
+    cp -r * $out/
+    wrapProgram $out/slic3r.pl --prefix PERL5LIB : $PERL5LIB
+    ln -s $out/slic3r.pl $out/bin/slic3r.pl
+  '';
+
+  meta = {
+    homepage = "http://www.linux-france.org/prj/imapsync/";
+    description = "Mail folder synchronizer between IMAP servers";
+    license = "GPLv2+";
+    maintainers = with stdenv.lib.maintainers; [ the-kenny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f8ceb043523..422c5de1743d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9115,6 +9115,8 @@ let
 
   slock = callPackage ../misc/screensavers/slock { };
 
+  slic3r = callPackage ../applications/misc/slic3r { };
+
   sourceAndTags = import ../misc/source-and-tags {
     inherit pkgs stdenv unzip lib ctags;
     hasktags = haskellPackages.myhasktags;
