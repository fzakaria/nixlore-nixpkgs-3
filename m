From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] OCRmyPDF: init at 5.4.3
Date: Sat, 25 Nov 2017 23:51:36 +0000
Message-ID: <32053.patch.77ab4f03c609@nixpkgs.nixlore.dev>
In-Reply-To: <32053@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053/commits/77ab4f03c60913cfce0917df20a35f9327b63b50
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/ocrmypdf/default.nix             | 82 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/applications/graphics/ocrmypdf/default.nix

diff --git a/pkgs/applications/graphics/ocrmypdf/default.nix b/pkgs/applications/graphics/ocrmypdf/default.nix
new file mode 100644
index 000000000000..031d2d5f2e84
--- /dev/null
+++ b/pkgs/applications/graphics/ocrmypdf/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  unpaper,
+  ghostscript,
+  tesseract,
+  qpdf,
+  glibcLocales,
+  pytest,
+  pytest_xdist,
+  pytestcov,
+  setuptools_scm,
+  pytest-helpers-namespace,
+  pytestrunner,
+  ruffus,
+  pillow,
+  reportlab,
+  pypdf2,
+  img2pdf,
+  cffi
+}:
+
+
+
+buildPythonApplication rec {
+  version = "5.4.3";
+  name = "OCRmyPDF-${version}";
+
+  src = fetchFromGitHub {
+    owner = "jbarlow83";
+    repo = "OCRmyPDF";
+    rev = "v${version}";
+    sha256 = "0vnn6g69vkqldbx76llmyz8h9ia7mkxcp290mxdsydy4bjjik6zf";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "ruffus == 2.6.3" "ruffus" \
+      --replace "Pillow == 4.3.0" "Pillow" \
+      --replace "reportlab == 3.4.0" "reportlab" \
+      --replace "PyPDF2 == 1.26.0" "PyPDF2" \
+      --replace "img2pdf == 0.2.4" "img2pdf" \
+      --replace "cffi == 1.11.2" "cffi"
+    substituteInPlace test_requirements.txt \
+      --replace "pytest >= 3.0" "pytest"
+    substituteInPlace ocrmypdf/lib/compile_leptonica.py \
+      --replace "©" "(c)"
+    export SETUPTOOLS_SCM_PRETEND_VERSION="${version}"
+    export LANG=en_US.UTF-8
+    export LC_ALL=en_US.UTF-8
+  '';
+
+  buildInputs = [ glibcLocales setuptools_scm ];
+
+  checkInputs = [  pytest pytest_xdist pytestcov pytest-helpers-namespace pytestrunner ];
+
+  # Issues with leptonica causes it to fail the tests. While this isn't fixed,
+  # only the --deskew option isn't working. All other options work just fine.
+  # https://github.com/jbarlow83/OCRmyPDF/issues/202#issuecomment-346965050
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    ruffus
+    pillow
+    reportlab
+    pypdf2
+    img2pdf
+    cffi
+    unpaper
+    ghostscript
+    tesseract
+    qpdf
+  ];
+
+  meta = with lib; {
+    homepage = https://github.com/jbarlow83/OCRmyPDF;
+    description = "Adds an OCR text layer to scanned PDF files, allowing them to be searched or copy-pasted.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hyper_ch ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a457769ff3e7..b2a330e4dec5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15909,6 +15909,8 @@ with pkgs;
 
   notion = callPackage ../applications/window-managers/notion { };
 
+  ocrmypdf = python3Packages.callPackage ../applications/graphics/ocrmypdf { };
+
   openshift = callPackage ../applications/networking/cluster/openshift { };
 
   oroborus = callPackage ../applications/window-managers/oroborus {};
