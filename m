From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] source-han-sans: fixed dead link
Date: Thu, 15 Jan 2015 01:36:33 +0000
Message-ID: <5778.patch.35810e164794@nixpkgs.nixlore.dev>
In-Reply-To: <5778@nixpkgs.nixlore.dev>
References: <5778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5778/commits/35810e16479453caf1e857d8dd396a16fc602298
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-han-sans/base.nix            | 13 +++++++------
 pkgs/data/fonts/source-han-sans/japanese.nix        |  5 ++---
 pkgs/data/fonts/source-han-sans/korean.nix          |  5 ++---
 .../fonts/source-han-sans/simplified-chinese.nix    |  5 ++---
 .../fonts/source-han-sans/traditional-chinese.nix   |  5 ++---
 5 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/data/fonts/source-han-sans/base.nix b/pkgs/data/fonts/source-han-sans/base.nix
index d319f41f2e52..dbe103bf00e3 100644
--- a/pkgs/data/fonts/source-han-sans/base.nix
+++ b/pkgs/data/fonts/source-han-sans/base.nix
@@ -1,26 +1,27 @@
-{version ? "1.000", prefix, url, sha256, description}:
+{version ? "1.001R", sha256 ? "0cwz3d8jancl0a7vbjxhnh1vgwsjba62lahfjya9yrjkp1ndxlap", region, prefix, description}:
 
-{stdenv, fetchurl, unzip}:
+{stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
   inherit version;
   name = "${prefix}-${version}";
 
   src = fetchurl {
-    inherit url sha256;
+    url = "https://github.com/adobe-fonts/source-han-sans/archive/${version}.tar.gz";
+    inherit sha256;
   };
 
-  buildInputs = [ unzip ];
+  buildInputs = [ ];
 
   installPhase = ''
     mkdir -p $out/share/fonts/truetype
-    cp $( find . -name '*.otf' ) $out/share/fonts/truetype
+    cp $( find SubsetOTF/${region} -name '*.otf' ) $out/share/fonts/truetype
   '';
 
   meta = {
     inherit description;
 
-    homepage = http://sourceforge.net/adobe/source-han-sans/;
+    homepage = https://github.com/adobe-fonts/source-han-sans;
     license = stdenv.lib.licenses.asl20;
   };
 }
diff --git a/pkgs/data/fonts/source-han-sans/japanese.nix b/pkgs/data/fonts/source-han-sans/japanese.nix
index 4aacdbf62e24..0ed81f59d619 100644
--- a/pkgs/data/fonts/source-han-sans/japanese.nix
+++ b/pkgs/data/fonts/source-han-sans/japanese.nix
@@ -1,6 +1,5 @@
 import ./base.nix {
   prefix = "source-han-sans-japanese";
-  url = "mirror://sourceforge/source-han-sans.adobe/SourceHanSansJP-1.000.zip";
-  sha256 = "c5930036660bea22ffceaa9e2df765776494800d330a59be7936ab3c763c4c82";
+  region = "JP";
   description = "Japanese subset of an open source Pan-CJK typeface";
-}
\ No newline at end of file
+}
diff --git a/pkgs/data/fonts/source-han-sans/korean.nix b/pkgs/data/fonts/source-han-sans/korean.nix
index cf3ecd9e12e2..17ca574a1db7 100644
--- a/pkgs/data/fonts/source-han-sans/korean.nix
+++ b/pkgs/data/fonts/source-han-sans/korean.nix
@@ -1,6 +1,5 @@
 import ./base.nix {
   prefix = "source-han-sans-korean";
-  url = "mirror://sourceforge/source-han-sans.adobe/SourceHanSansKR-1.000.zip";
-  sha256 = "8eed4ad092fcf640e44f73ba510e0ed1c1cabf79776f68d02820734bbba21cf8";
+  region = "KR";
   description = "Korean subset of an open source Pan-CJK typeface";
-}
\ No newline at end of file
+}
diff --git a/pkgs/data/fonts/source-han-sans/simplified-chinese.nix b/pkgs/data/fonts/source-han-sans/simplified-chinese.nix
index 8e920455e453..d7d00e512ac8 100644
--- a/pkgs/data/fonts/source-han-sans/simplified-chinese.nix
+++ b/pkgs/data/fonts/source-han-sans/simplified-chinese.nix
@@ -1,6 +1,5 @@
 import ./base.nix {
   prefix = "source-han-sans-simplified-chinese";
-  url = "mirror://sourceforge/source-han-sans.adobe/SourceHanSansCN-1.000.zip";
-  sha256 = "88117aa8f8b4ab65d6f7a919a5e1b06d6c00f75b1abecccf120246536123754d";
+  region = "CN";
   description = "Simplified Chinese subset of an open source Pan-CJK typeface";
-}
\ No newline at end of file
+}
diff --git a/pkgs/data/fonts/source-han-sans/traditional-chinese.nix b/pkgs/data/fonts/source-han-sans/traditional-chinese.nix
index b25db8a2515a..f757b73ed320 100644
--- a/pkgs/data/fonts/source-han-sans/traditional-chinese.nix
+++ b/pkgs/data/fonts/source-han-sans/traditional-chinese.nix
@@ -1,6 +1,5 @@
 import ./base.nix {
   prefix = "source-han-sans-traditional-chinese";
-  url = "mirror://sourceforge/source-han-sans.adobe/SourceHanSansTWHK-1.000.zip";
-  sha256 = "2371a726757a51322243b1ed7a9fde562621b0813b5e6d6443e06847ad7bbd20";
+  region = "TW";
   description = "Traditional Chinese subset of an open source Pan-CJK typeface";
-}
\ No newline at end of file
+}
