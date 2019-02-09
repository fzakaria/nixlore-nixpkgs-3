From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excelCompare: init at 0.6.1
Date: Sat, 09 Feb 2019 20:11:30 +0000
Message-ID: <55434.rc255311776@nixpkgs.nixlore.dev>
In-Reply-To: <55434.rc255269529@nixpkgs.nixlore.dev>
References: <55434@nixpkgs.nixlore.dev> <55434.rc255269529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55434#discussion_r255311776
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/excelCompare/default.nix b/pkgs/tools/text/excelCompare/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r bin $out/bin
> +    chmod 555 $out/bin/excel_cmp
> +    mv $out/bin/excel_cmp $out/bin/excel_cmp.sh
> +    makeWrapper $out/bin/excel_cmp.sh $out/bin/excel_cmp \
> +      --prefix PATH : ${lib.makeBinPath [ jdk ]}

this works for me:
```diff
diff --git a/pkgs/tools/text/excelCompare/default.nix b/pkgs/tools/text/excelCompare/default.nix
index a0ec897eb5e..b433aa5e518 100644
--- a/pkgs/tools/text/excelCompare/default.nix
+++ b/pkgs/tools/text/excelCompare/default.nix
@@ -1,4 +1,4 @@
-{stdenv, lib, fetchurl, makeWrapper, unzip, jdk}:
+{stdenv, lib, fetchurl, makeWrapper, unzip, jre}:
 
 stdenv.mkDerivation rec {
   name = "ExcelCompare-${version}";
@@ -7,16 +7,14 @@ stdenv.mkDerivation rec {
     url = "https://github.com/na-ka-na/ExcelCompare/releases/download/${version}/ExcelCompare-${version}.zip";
     sha256 = "1304qraazqm8mgjgnijzl070l0haa8jds7spnsy3xwh3vda0ka4x";
   };
-  buildInputs = [ jdk unzip makeWrapper ];
+  nativeBuildInputs = [ unzip makeWrapper ];
   sourceRoot = ".";
 
   installPhase = ''
-    mkdir -p $out
-    cp -r bin $out/bin
-    chmod 555 $out/bin/excel_cmp
-    mv $out/bin/excel_cmp $out/bin/excel_cmp.sh
-    makeWrapper $out/bin/excel_cmp.sh $out/bin/excel_cmp \
-      --prefix PATH : ${lib.makeBinPath [ jdk ]}
+    install -Dt $out/share/excelcmp bin/dist/*
+    mkdir -p $out/bin
+    makeWrapper ${jre}/bin/java $out/bin/excelcmp \
+      --add-flags "-ea -cp $out/share/excelcmp/\* com.ka.spreadsheet.diff.SpreadSheetDiffer"
   '';
 
   meta = {
```
the trick is to prevent the wildcard `*` from being expanded by the shell
