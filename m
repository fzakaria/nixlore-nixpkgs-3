From: "Lassi Haasio" <ilikeavocadoes@hush.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] excelCompare: init at 0.6.1
Date: Fri, 08 Feb 2019 09:44:54 +0000
Message-ID: <55434.patch.b66a76de9ecb@nixpkgs.nixlore.dev>
In-Reply-To: <55434@nixpkgs.nixlore.dev>
References: <55434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55434/commits/b66a76de9ecb371a60c05fdf932cdaca8b36a77f
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/excelCompare/default.nix | 26 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/text/excelCompare/default.nix

diff --git a/pkgs/tools/text/excelCompare/default.nix b/pkgs/tools/text/excelCompare/default.nix
new file mode 100644
index 000000000000..7dd2a6864215
--- /dev/null
+++ b/pkgs/tools/text/excelCompare/default.nix
@@ -0,0 +1,26 @@
+{stdenv, lib, fetchurl, makeWrapper, unzip, jre}:
+
+stdenv.mkDerivation rec {
+  name = "ExcelCompare-${version}";
+  version = "0.6.1";
+  src = fetchurl {
+    url = "https://github.com/na-ka-na/ExcelCompare/releases/download/${version}/ExcelCompare-${version}.zip";
+    sha256 = "1304qraazqm8mgjgnijzl070l0haa8jds7spnsy3xwh3vda0ka4x";
+  };
+  buildInputs = [ jre ];
+  nativeBuildInputs = [ unzip makeWrapper ];
+  sourceRoot = ".";
+
+  installPhase = ''
+    install -Dt $out/share/excel_cmp bin/dist/*
+    mkdir -p $out/bin
+    makeWrapper ${jre}/bin/java $out/bin/excel_cmp \
+      --add-flags "-ea -cp $out/share/excel_cmp/\* com.ka.spreadsheet.diff.SpreadSheetDiffer"
+  '';
+
+  meta = {
+    description = "Command line tool (and API) for diffing Excel Workbooks";
+    homepage = https://github.com/na-ka-na/ExcelCompare;
+    maintainers = stdenv.lib.maintainers.ilikeavocadoes;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b660681a6b84..41f7e6ff409a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2504,6 +2504,8 @@ in
 
   exa = callPackage ../tools/misc/exa { };
 
+  excelCompare = callPackage ../tools/text/excelCompare { };
+
   exempi = callPackage ../development/libraries/exempi {
     stdenv = if stdenv.isi686 then overrideCC stdenv gcc6 else stdenv;
   };
