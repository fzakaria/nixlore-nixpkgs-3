From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] docbook-utils: init at 0.6.15
Date: Sun, 13 Dec 2026 11:35:11 +0000
Message-ID: <601807.patch.c58c6b733874@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/c58c6b73387484fb1558933125f94dd0a4954b33
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113511.beDbhIefDBmJ3uW-dXLMNeSnWg0g0RdWpnxu7-PvUBU@z>

---
 .../fix-configure-and-skip-docs.patch         | 26 +++++++
 pkgs/by-name/do/docbook-utils/package.nix     | 69 +++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/do/docbook-utils/fix-configure-and-skip-docs.patch
 create mode 100644 pkgs/by-name/do/docbook-utils/package.nix

diff --git a/pkgs/by-name/do/docbook-utils/fix-configure-and-skip-docs.patch b/pkgs/by-name/do/docbook-utils/fix-configure-and-skip-docs.patch
new file mode 100644
index 000000000000..c6fc8c86e9ff
--- /dev/null
+++ b/pkgs/by-name/do/docbook-utils/fix-configure-and-skip-docs.patch
@@ -0,0 +1,26 @@
+diff --git a/configure.ac b/configure.ac
+--- a/configure.ac
++++ b/configure.ac
+@@ -21,11 +21,11 @@
+ AC_SUBST(docdir)
+ 
+ dnl Checks for programs.
+-jade_bindirs="/usr/bin /usr/local/bin"
++jade_bindirs="`echo $PATH | tr ':' ' '` /usr/bin /usr/local/bin"
+ AC_FIND_PROGRAM(nsgmls, $jade_bindirs, jade_bindir)
+ AC_SUBST(jade_bindir)
+ 
+-perl_bindirs="/usr/bin /usr/local/bin"
++perl_bindirs="`echo $PATH | tr ':' ' '` /usr/bin /usr/local/bin"
+ AC_FIND_PROGRAM(perl, $perl_bindirs, perl_bindir)
+ AC_SUBST(perl_bindir)
+ 
+diff --git a/Makefile.am b/Makefile.am
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -1,4 +1,4 @@
+-SUBDIRS = backends bin doc frontends helpers
++SUBDIRS = backends bin frontends helpers
+ 
+ sgmldudir = $(prefix)/share/sgml/docbook/utils-@VERSION@
+ sgmldu_DATA = docbook-utils.dsl
diff --git a/pkgs/by-name/do/docbook-utils/package.nix b/pkgs/by-name/do/docbook-utils/package.nix
new file mode 100644
index 000000000000..f62f3150fb82
--- /dev/null
+++ b/pkgs/by-name/do/docbook-utils/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  makeWrapper,
+  perl,
+  perlPackages,
+  opensp,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docbook-utils";
+  version = "0.6.15";
+
+  src = fetchFromGitHub {
+    owner = "devexp-db";
+    repo = "docbook-utils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xqDQfAm4cgee8mH0hHUb3PBB37VHB4Sam1/Clatrbyk=";
+  };
+
+  patches = [
+    # Find perl/nsgmls via PATH (Nix store) and skip building bundled SGML docs
+    # (they require DocBook 3.1 DTD/catalog setup).
+    ./fix-configure-and-skip-docs.patch
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    makeWrapper
+    perl
+    opensp
+  ];
+
+  buildInputs = [
+    perl
+  ];
+
+  postInstall = ''
+    mkdir -p $out/libexec/docbook-utils
+    ln -s ${opensp}/bin/onsgmls $out/libexec/docbook-utils/nsgmls
+    ln -s ${perlPackages.SGMLSpm}/bin/sgmlspl.pl $out/libexec/docbook-utils/sgmlspl
+
+    wrapProgram $out/bin/jw \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          opensp
+          which
+          perl
+        ]
+      }:$out/libexec/docbook-utils \
+      --prefix PERL5LIB : ${perlPackages.makePerlPath [ perlPackages.SGMLSpm ]}
+  '';
+
+  meta = {
+    description = "Shell scripts for managing DocBook documents";
+    homepage = "https://github.com/devexp-db/docbook-utils";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    mainProgram = "docbook2man";
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
