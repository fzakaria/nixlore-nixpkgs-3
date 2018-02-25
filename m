From: "Olgierd Grzyb" <kontakt@olgierd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texpretty: init at 0.02
Date: Sun, 25 Feb 2018 12:43:38 +0000
Message-ID: <35538.patch.00c7fac3300d@nixpkgs.nixlore.dev>
In-Reply-To: <35538@nixpkgs.nixlore.dev>
References: <35538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35538/commits/00c7fac3300d85035a197257f29e6b16cd0ce1a7
X-GitHub-Login: logarytm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                   |  1 +
 pkgs/tools/text/texpretty/default.nix | 37 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/text/texpretty/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0cc8fe522a21..1b152718866d 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -391,6 +391,7 @@
   lluchs = "Lukas Werling <lukas.werling@gmail.com>";
   lnl7 = "Daiderd Jordan <daiderd@gmail.com>";
   lo1tuma = "Mathias Schreck <schreck.mathias@gmail.com>";
+  logarytm = "Olgierd Grzyb <kontakt@olgierd.me>";
   loskutov = "Ignat Loskutov <ignat.loskutov@gmail.com>";
   lovek323 = "Jason O'Conal <jason@oconal.id.au>";
   lowfatcomputing = "Andreas Wagner <andreas.wagner@lowfatcomputing.org>";
diff --git a/pkgs/tools/text/texpretty/default.nix b/pkgs/tools/text/texpretty/default.nix
new file mode 100644
index 000000000000..481b1232c43b
--- /dev/null
+++ b/pkgs/tools/text/texpretty/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, perl, nettools, texinfo, bison, flex
+, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "texpretty-${version}";
+  version = "0.02";
+
+  src = fetchurl {
+    sha256 = "1ixnlwz0hzqx9mync630pd5gh26mdlz1ah9mr5qjz1b0gpl0p9sm";
+    url = http://ftp.math.utah.edu/pub/texpretty/texpretty-0.02.tar.gz;
+  };
+
+  buildInputs = [ nettools perl texinfo bison flex pkgconfig ];
+
+  postUnpack = ''
+    mkdir -p $out/bin $out/man/man1
+  '';
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "TeX prettyprinter";
+    homepage = http://ftp.math.utah.edu/pub/texpretty/;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ logarytm ];
+
+    longDescription = ''
+      texpretty filters its TeX input from stdin, or from one or more files
+      named on the command line, and prettyprints it to stdout.  Most
+      formatting systems based on TeX, including AmSTeX, AmSLaTeX, ETeX (K.
+      Berry's Extended plain TeX), LAmSTeX, LaTeX, and SliTeX, are handled
+      reasonably well.  texpretty also includes support for the Free Software
+      Foundation's GNU Project TeXinfo, whose markup syntax resembles that of
+      scribe(1) rather than that of TeX.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5563685c361..6877169954d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4947,6 +4947,8 @@ with pkgs;
 
   texmaker = callPackage ../applications/editors/texmaker { };
 
+  texpretty = callPackage ../tools/text/texpretty { };
+
   texstudio = callPackage ../applications/editors/texstudio { };
 
   textadept = callPackage ../applications/editors/textadept { };
