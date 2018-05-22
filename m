From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] using 'python3Packages' instead of 'pythonPackages'
Date: Tue, 22 May 2018 15:52:32 +0000
Message-ID: <40925.patch.d9899a50e3aa@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925/commits/d9899a50e3aad3fc6f9de0cd96cd41903ff61ce2
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/invoice2data/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/invoice2data/default.nix b/pkgs/tools/text/invoice2data/default.nix
index 2d0b21e4eec2..f88b4308f597 100644
--- a/pkgs/tools/text/invoice2data/default.nix
+++ b/pkgs/tools/text/invoice2data/default.nix
@@ -1,10 +1,10 @@
-{ stdenv, pythonPackages, xpdf, imagemagick, tesseract }:
+{ stdenv, python3Packages, xpdf, imagemagick, tesseract }:
 
-pythonPackages.buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "invoice2data";
   version = "0.2.93";
 
-  src = pythonPackages.fetchPypi {
+  src = python3Packages.fetchPypi {
     inherit pname version;
     sha256 = "1phz0a8jxg074k0im7shrrdfvdps7bn1fa4zwcf8q3sa2iig26l4";
   };
@@ -12,7 +12,7 @@ pythonPackages.buildPythonPackage rec {
   makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ imagemagick xpdf tesseract ]}" ];
 
   # pdfminer is an optional way to parse PDF files, but it has some issues at the moment. also, pdfminer.six will needed to be packaged too.
-  propagatedBuildInputs = with pythonPackages; [ unidecode dateparser pyyaml pillow chardet ];
+  propagatedBuildInputs = with python3Packages; [ unidecode dateparser pyyaml pillow chardet ];
 
   # Tests fails even when ran manually on my ubuntu machine !!
   doCheck = false;
@@ -23,5 +23,4 @@ pythonPackages.buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
   };
-
 }
