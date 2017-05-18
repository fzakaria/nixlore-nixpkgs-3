From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] timelapse-deflicker: init at 142acd1
Date: Thu, 18 May 2017 23:05:34 +0000
Message-ID: <25904.patch.5bfcfa8a5daf@nixpkgs.nixlore.dev>
In-Reply-To: <25904@nixpkgs.nixlore.dev>
References: <25904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25904/commits/5bfcfa8a5dafa8ac5ff352b90126cac8f29dd2b6
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/timelapse-deflicker/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/perl-packages.nix              | 13 +++++++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/graphics/timelapse-deflicker/default.nix

diff --git a/pkgs/applications/graphics/timelapse-deflicker/default.nix b/pkgs/applications/graphics/timelapse-deflicker/default.nix
new file mode 100644
index 000000000000..35aceb9a73d7
--- /dev/null
+++ b/pkgs/applications/graphics/timelapse-deflicker/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchgit, makeWrapper, perl, perlPackages }:
+
+stdenv.mkDerivation rec {
+  name = "timelapse-deflicker-${version}";
+  version = "142acd1";
+
+  src = fetchgit {
+    url = "https://github.com/cyberang3l/timelapse-deflicker.git";
+    rev = "142acd1";
+    sha256 = "0bbfnrdycrpyz7rqrql5ib9qszny7z5xpqp65c1mxqd2876gv960";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv timelapse-deflicker.pl $out/bin/timelapse-deflicker
+
+    wrapProgram $out/bin/timelapse-deflicker --prefix PERL5LIB : \
+      "${with perlPackages; stdenv.lib.makePerlPath [
+        PerlMagick
+        TermProgressBar
+        ImageExifTool
+        FileType
+        ClassMethodMaker
+      ]}"
+  '';
+
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
+
+  buildInputs = [ makeWrapper perl ];
+
+  meta = with stdenv.lib; {
+    description = "Simple script to deflicker images taken for timelapses";
+    homepage = https://github.com/cyberang3l/timelapse-deflicker;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61e16743d322..e60038ba9062 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4243,6 +4243,8 @@ with pkgs;
 
   timemachine = callPackage ../applications/audio/timemachine { };
 
+  timelapse-deflicker = callPackage ../applications/graphics/timelapse-deflicker { };
+
   timetrap = callPackage ../applications/office/timetrap { };
 
   tinc = callPackage ../tools/networking/tinc { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c1114fd049a5..e6c339c99207 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5535,6 +5535,19 @@ let self = _self // overrides; _self = with self; {
 
   FileTemp = null;
 
+  FileType = buildPerlPackage {
+    name = "File-Type-0.22";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/P/PM/PMISON/File-Type-0.22.tar.gz;
+      sha256 = "0hfkaafp6wb0nw19x47wc6wc9mwlw8s2rxiii3ylvzapxxgxjp6k";
+    };
+    meta = {
+      description = "File::Type uses magic numbers (typically at the start of a file) to determine the MIME type of that file.";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      platforms = with stdenv.lib.platforms; linux ++ darwin;
+    };
+  };
+
   FileSlurp = buildPerlPackage {
     name = "File-Slurp-9999.19";
     # WARNING: check on next update if deprecation warning is gone
