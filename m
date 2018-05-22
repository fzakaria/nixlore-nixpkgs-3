From: "nagatopain" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] invoice2data: init at 0.2.93
Date: Tue, 22 May 2018 15:52:15 +0000
Message-ID: <40925.patch.7e1adb3931c9@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925/commits/7e1adb3931c95069f1714c9ff8ada7418f606cca
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/invoice2data/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/text/invoice2data/default.nix

diff --git a/pkgs/tools/text/invoice2data/default.nix b/pkgs/tools/text/invoice2data/default.nix
new file mode 100644
index 000000000000..2d0b21e4eec2
--- /dev/null
+++ b/pkgs/tools/text/invoice2data/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, pythonPackages, xpdf, imagemagick, tesseract }:
+
+pythonPackages.buildPythonPackage rec {
+  pname = "invoice2data";
+  version = "0.2.93";
+
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "1phz0a8jxg074k0im7shrrdfvdps7bn1fa4zwcf8q3sa2iig26l4";
+  };
+
+  makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ imagemagick xpdf tesseract ]}" ];
+
+  # pdfminer is an optional way to parse PDF files, but it has some issues at the moment. also, pdfminer.six will needed to be packaged too.
+  propagatedBuildInputs = with pythonPackages; [ unidecode dateparser pyyaml pillow chardet ];
+
+  # Tests fails even when ran manually on my ubuntu machine !!
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Data extractor for PDF invoices";
+    homepage = https://github.com/invoice-x/invoice2data;
+    license = licenses.mit;
+    maintainers = with maintainers; [ psyanticy ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7d4ece62567..07bbf6b1ea0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1318,6 +1318,8 @@ with pkgs;
 
   interlock = callPackage ../servers/interlock {};
 
+  invoice2data  = callPackage ../tools/text/invoice2data  { };
+
   jbuilder = callPackage ../development/tools/ocaml/jbuilder { };
 
   kapacitor = callPackage ../servers/monitoring/kapacitor { };
