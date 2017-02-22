From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP - pythonPackages.WeasyPrint: init at 0.34
Date: Wed, 22 Feb 2017 13:33:19 +0000
Message-ID: <23077.patch.c08af7da6df8@nixpkgs.nixlore.dev>
In-Reply-To: <23077@nixpkgs.nixlore.dev>
References: <23077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23077/commits/c08af7da6df852684cb74fecabec7aa1509fa04e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weasyprint/default.nix     | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/weasyprint/default.nix

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
new file mode 100644
index 000000000000..14b4cc4aa53c
--- /dev/null
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, fetchurl
+, buildPythonPackage
+, cairosvg
+, cffi
+, cssselect
+, glib
+, html5lib
+, lxml
+, pango
+, pygobject2
+, Pyphen
+, tinycss
+, pytest
+, fontconfig
+}:
+
+let
+  pname = "WeasyPrint";
+  version = "0.34";
+in buildPythonPackage rec {
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+    sha256 = "5afb18e90bb6da4c11ffc31730f30c7f6f40bc828d58376756e1dc8757e38e06";
+  };
+# Need to fix a couple more libraries!
+  postPatch = ''
+    substituteInPlace weasyprint/text.py --replace "libgobject-2.0.so" "${glib.out}/lib/libgobject-2.0.so"
+    substituteInPlace weasyprint/text.py --replace "libpango-1.0.so" "${pango.out}/lib/libpango-1.0.so"
+    substituteInPlace weasyprint/text.py --replace "libpangocairo-1.0.so" "${pango.out}/lib/libpangocairo-1.0.so"
+    substituteInPlace weasyprint/fonts.py --replace "libfontconfig.so.1" "${fontconfig.lib}/lib/libfontconfig.so.1"
+    substituteInPlace weasyprint/fonts.py --replace "libpangoft2-1.0.so" "${pango.out}/lib/libpangoft2-1.0.so"
+
+  '';
+
+  checkPhase = ''
+    py.test
+  '';
+
+  doCheck = false;
+
+
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ cairosvg Pyphen cffi cssselect lxml html5lib tinycss pygobject2 ];
+
+
+  meta = {
+    homepage = http://weasyprint.org/;
+    description = "Converts web documents to PDF";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62246335fdab..63712e074324 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26571,6 +26571,8 @@ EOF
     };
   };
 
+  WeasyPrint = callPackage ../development/python-modules/weasyprint {};
+
   webassets = buildPythonPackage rec {
     name = "webassets-${version}";
     version = "0.12.0";
