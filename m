From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vollkorn: init at 4.105
Date: Fri, 20 Mar 2020 21:10:58 +0000
Message-ID: <83028.patch.c0560d180f8c@nixpkgs.nixlore.dev>
In-Reply-To: <83028@nixpkgs.nixlore.dev>
References: <83028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83028/commits/c0560d180f8c3341b46b1a6871bdb28a19e02bfa
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/vollkorn/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/data/fonts/vollkorn/default.nix

diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
new file mode 100644
index 000000000000..a67d774fd737
--- /dev/null
+++ b/pkgs/data/fonts/vollkorn/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchzip }:
+let
+  version = "4.105";
+in fetchzip rec {
+  name = "vollkorn-${version}";
+
+  url = "http://vollkorn-typeface.com/download/vollkorn-4-105.zip";
+
+  postFetch = ''
+    mkdir -p $out/share/{doc,fonts}
+    unzip -j $downloadedFile \*.ttf   -d $out/share/fonts/truetype
+    unzip -j $downloadedFile \*.otf   -d $out/share/fonts/opentype
+    unzip -j $downloadedFile \*.woff  -d $out/share/fonts/woff
+    unzip -j $downloadedFile \*.woff2 -d $out/share/fonts/woff2
+    unzip -j $downloadedFile \*.eot   -d $out/share/fonts/EOT
+    unzip -j $downloadedFile {Fontlog,OFL,OFL-FAQ}.txt  -d "$out/share/doc/${name}"
+  '';
+
+  sha256 = "0inm64q7bsg0z9hx5ba1qqcchrg7b3qaqkd4h63392515dnpjks9";
+
+  meta = with lib; {
+    homepage = "http://vollkorn-typeface.com/";
+    description = "The free and healthy typeface for bread and butter use";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ rasendubi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68851738f9e2..6909ae7903f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7116,6 +7116,8 @@ in
 
   volatility = callPackage ../tools/security/volatility { };
 
+  vollkorn = callPackage ../data/fonts/vollkorn { };
+
   vbetool = callPackage ../tools/system/vbetool { };
 
   vde2 = callPackage ../tools/networking/vde2 { };
