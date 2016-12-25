From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/88] libbytesize: init at 0.8
Date: Sun, 25 Dec 2016 06:10:03 +0000
Message-ID: <21403.patch.f59b1f6dd084@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/f59b1f6dd08418b6b89db3c9425c6fbd1278c84b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for libblockdev, one of its implicit dependencies.

In order to successfully build the docs, we needed to pass
XML_CATALOG_FILES so that xsltproc (called by gtkdoc-mkhtml) is able to
find them.

The package only works with Python 3, so I'm explicitly depending on
python3Packages.

Tested by building against i686-linux and x86_64-linux, which is why I
set platforms to only Linux (don't have anything else to test on).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../libraries/libbytesize/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/libbytesize/default.nix

diff --git a/pkgs/development/libraries/libbytesize/default.nix b/pkgs/development/libraries/libbytesize/default.nix
new file mode 100644
index 000000000000..fed418e01000
--- /dev/null
+++ b/pkgs/development/libraries/libbytesize/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
+, pcre, gmp, mpfr, gtkdoc, docbook_xsl
+, python3Packages
+# Only needed for tests:
+, glibcLocales
+}:
+
+stdenv.mkDerivation rec {
+  name = "libbytesize-${version}";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "rhinstaller";
+    repo = "libbytesize";
+    rev = version;
+    sha256 = "1khdfbx316aq4sbw4g2dgzwqi1nbw76rbwjmjx6libzsm6ibbsww";
+  };
+
+  postPatch = ''
+    sed -i -e 's,libbytesize.so.1,'"$out/lib/"'&,' src/python/bytesize.py
+  '';
+
+  XML_CATALOG_FILES = "${docbook_xsl}/xml/xsl/docbook/catalog.xml";
+
+  buildInputs = [
+    python3Packages.python pcre gmp mpfr
+    # Only needed for tests:
+    python3Packages.pocketlint glibcLocales
+  ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig gtkdoc ];
+  propagatedBuildInputs = [ python3Packages.six ];
+
+  doInstallCheck = true;
+  installCheckTarget = "check";
+  preInstallCheck = "patchShebangs tests";
+
+  meta = {
+    homepage = "https://github.com/rhinstaller/libbytesize";
+    description = "Library for working with arbitrary big sizes in bytes";
+    license = stdenv.lib.licenses.lgpl21Plus;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac794115631d..995c7f20017a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7697,6 +7697,10 @@ in
 
   libburn = callPackage ../development/libraries/libburn { };
 
+  libbytesize = callPackage ../development/libraries/libbytesize {
+    inherit (gnome2) gtkdoc;
+  };
+
   libcaca = callPackage ../development/libraries/libcaca {
     inherit (xlibs) libX11 libXext;
   };
