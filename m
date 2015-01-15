From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] source-han-sans: simplified package definitions
Date: Thu, 15 Jan 2015 01:36:34 +0000
Message-ID: <5778.patch.28e8c542bee3@nixpkgs.nixlore.dev>
In-Reply-To: <5778@nixpkgs.nixlore.dev>
References: <5778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5778/commits/28e8c542bee3b581aa3f3fd608dff1efab0ad854
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-han-sans/base.nix      | 27 ----------
 pkgs/data/fonts/source-han-sans/default.nix   | 49 +++++++++++++++++++
 pkgs/data/fonts/source-han-sans/japanese.nix  |  5 --
 pkgs/data/fonts/source-han-sans/korean.nix    |  5 --
 .../source-han-sans/simplified-chinese.nix    |  5 --
 .../source-han-sans/traditional-chinese.nix   |  5 --
 pkgs/top-level/all-packages.nix               |  9 ++--
 7 files changed, 54 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/data/fonts/source-han-sans/base.nix
 create mode 100644 pkgs/data/fonts/source-han-sans/default.nix
 delete mode 100644 pkgs/data/fonts/source-han-sans/japanese.nix
 delete mode 100644 pkgs/data/fonts/source-han-sans/korean.nix
 delete mode 100644 pkgs/data/fonts/source-han-sans/simplified-chinese.nix
 delete mode 100644 pkgs/data/fonts/source-han-sans/traditional-chinese.nix

diff --git a/pkgs/data/fonts/source-han-sans/base.nix b/pkgs/data/fonts/source-han-sans/base.nix
deleted file mode 100644
index dbe103bf00e3..000000000000
--- a/pkgs/data/fonts/source-han-sans/base.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{version ? "1.001R", sha256 ? "0cwz3d8jancl0a7vbjxhnh1vgwsjba62lahfjya9yrjkp1ndxlap", region, prefix, description}:
-
-{stdenv, fetchurl}:
-
-stdenv.mkDerivation rec {
-  inherit version;
-  name = "${prefix}-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/adobe-fonts/source-han-sans/archive/${version}.tar.gz";
-    inherit sha256;
-  };
-
-  buildInputs = [ ];
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp $( find SubsetOTF/${region} -name '*.otf' ) $out/share/fonts/truetype
-  '';
-
-  meta = {
-    inherit description;
-
-    homepage = https://github.com/adobe-fonts/source-han-sans;
-    license = stdenv.lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/data/fonts/source-han-sans/default.nix b/pkgs/data/fonts/source-han-sans/default.nix
new file mode 100644
index 000000000000..1484a96b03c2
--- /dev/null
+++ b/pkgs/data/fonts/source-han-sans/default.nix
@@ -0,0 +1,49 @@
+{stdenv, fetchurl}:
+
+let
+  makePackage = {language, region, description}: stdenv.mkDerivation rec {
+    version = "1.001R";
+    name = "source-han-sans-${language}-${version}";
+
+    src = fetchurl {
+      url = "https://github.com/adobe-fonts/source-han-sans/archive/${version}.tar.gz";
+      sha256 = "0cwz3d8jancl0a7vbjxhnh1vgwsjba62lahfjya9yrjkp1ndxlap";
+    };
+
+    buildInputs = [ ];
+
+    installPhase = ''
+      mkdir -p $out/share/fonts/truetype
+      cp $( find SubsetOTF/${region} -name '*.otf' ) $out/share/fonts/truetype
+    '';
+
+    meta = {
+      inherit description;
+
+      homepage = https://github.com/adobe-fonts/source-han-sans;
+      license = stdenv.lib.licenses.asl20;
+    };
+  };
+in
+{
+  japanese = makePackage {
+    language = "japanese";
+    region = "JP";
+    description = "Japanese subset of an open source Pan-CJK typeface";
+  };
+  korean = makePackage {
+    language = "korean";
+    region = "KR";
+    description = "Korean subset of an open source Pan-CJK typeface";
+  };
+  simplified-chinese = makePackage {
+    language = "simplified-chinese";
+    region = "CN";
+    description = "Simplified Chinese subset of an open source Pan-CJK typeface";
+  };
+  traditional-chinese = makePackage {
+    language = "traditional-chinese";
+    region = "TW";
+    description = "Traditional Chinese subset of an open source Pan-CJK typeface";
+  };
+}
diff --git a/pkgs/data/fonts/source-han-sans/japanese.nix b/pkgs/data/fonts/source-han-sans/japanese.nix
deleted file mode 100644
index 0ed81f59d619..000000000000
--- a/pkgs/data/fonts/source-han-sans/japanese.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-import ./base.nix {
-  prefix = "source-han-sans-japanese";
-  region = "JP";
-  description = "Japanese subset of an open source Pan-CJK typeface";
-}
diff --git a/pkgs/data/fonts/source-han-sans/korean.nix b/pkgs/data/fonts/source-han-sans/korean.nix
deleted file mode 100644
index 17ca574a1db7..000000000000
--- a/pkgs/data/fonts/source-han-sans/korean.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-import ./base.nix {
-  prefix = "source-han-sans-korean";
-  region = "KR";
-  description = "Korean subset of an open source Pan-CJK typeface";
-}
diff --git a/pkgs/data/fonts/source-han-sans/simplified-chinese.nix b/pkgs/data/fonts/source-han-sans/simplified-chinese.nix
deleted file mode 100644
index d7d00e512ac8..000000000000
--- a/pkgs/data/fonts/source-han-sans/simplified-chinese.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-import ./base.nix {
-  prefix = "source-han-sans-simplified-chinese";
-  region = "CN";
-  description = "Simplified Chinese subset of an open source Pan-CJK typeface";
-}
diff --git a/pkgs/data/fonts/source-han-sans/traditional-chinese.nix b/pkgs/data/fonts/source-han-sans/traditional-chinese.nix
deleted file mode 100644
index f757b73ed320..000000000000
--- a/pkgs/data/fonts/source-han-sans/traditional-chinese.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-import ./base.nix {
-  prefix = "source-han-sans-traditional-chinese";
-  region = "TW";
-  description = "Traditional Chinese subset of an open source Pan-CJK typeface";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0cb0c8901ca..06a73bf26eb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9181,10 +9181,11 @@ let
 
   source-serif-pro = callPackage ../data/fonts/source-serif-pro { };
 
-  source-han-sans-japanese = callPackage ../data/fonts/source-han-sans/japanese.nix {};
-  source-han-sans-korean = callPackage ../data/fonts/source-han-sans/korean.nix {};
-  source-han-sans-simplified-chinese = callPackage ../data/fonts/source-han-sans/simplified-chinese.nix {};
-  source-han-sans-traditional-chinese = callPackage ../data/fonts/source-han-sans/traditional-chinese.nix {};
+  sourceHanSansPackages = callPackage ../data/fonts/source-han-sans {};
+  source-han-sans-japanese = sourceHanSansPackages.japanese;
+  source-han-sans-korean = sourceHanSansPackages.korean;
+  source-han-sans-simplified-chinese = sourceHanSansPackages.simplified-chinese;
+  source-han-sans-traditional-chinese = sourceHanSansPackages.traditional-chinese;
 
   tango-icon-theme = callPackage ../data/icons/tango-icon-theme { };
 
