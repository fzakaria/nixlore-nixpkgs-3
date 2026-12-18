From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pdfplumber: skip failing test
Date: Fri, 18 Dec 2026 13:10:13 +0000
Message-ID: <604207.patch.951cc6e95aa3@nixpkgs.nixlore.dev>
In-Reply-To: <604207@nixpkgs.nixlore.dev>
References: <604207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604207/commits/951cc6e95aa3b009dc9e92d9971b7dfa6a2fdeec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218131013.kH931GstbFPw78I5yBFD3Z0Q84o08KFED4CG9TsuMgc@z>

---
 pkgs/development/python-modules/pdfplumber/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pdfplumber/default.nix b/pkgs/development/python-modules/pdfplumber/default.nix
index 678c17cacc69..080dbdff155e 100644
--- a/pkgs/development/python-modules/pdfplumber/default.nix
+++ b/pkgs/development/python-modules/pdfplumber/default.nix
@@ -58,6 +58,10 @@ buildPythonPackage rec {
     "tests/test_convert.py::Test::test_cli_csv"
     "tests/test_convert.py::Test::test_cli_csv_exclude"
     "tests/test_convert.py::Test::test_csv"
+
+    # OverflowError: cannot fit 'int' into an index-sized integer
+    # (pypdfium2 fails to render a fuzzed PDF with a huge page height)
+    "tests/test_oss_fuzz.py::Test::test_load"
   ];
 
   pythonImportsCheck = [ "pdfplumber" ];
