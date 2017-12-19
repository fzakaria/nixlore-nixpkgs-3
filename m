From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibm-plex: init at 0.5.3
Date: Tue, 19 Dec 2017 20:23:33 +0000
Message-ID: <32861.patch.af1327a88136@nixpkgs.nixlore.dev>
In-Reply-To: <32861@nixpkgs.nixlore.dev>
References: <32861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32861/commits/af1327a8813669e0dee9889a2748c2dcfbb0ae52
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ibm-plex/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/data/fonts/ibm-plex/default.nix

diff --git a/pkgs/data/fonts/ibm-plex/default.nix b/pkgs/data/fonts/ibm-plex/default.nix
new file mode 100644
index 000000000000..573cb432085e
--- /dev/null
+++ b/pkgs/data/fonts/ibm-plex/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub }:
+
+let version = "0.5.3";
+in fetchFromGitHub rec {
+  name = "ibm-plex-${version}";
+
+  owner = "IBM";
+  repo = "type";
+  rev = "v${version}";
+  sha256 = "1im7sid3qsk4wnm0yhq9h7i50bz46jksqxv60svdfnsrwq0krd1h";
+
+  postFetch = ''
+    tar --strip-components=1 -xzvf $downloadedFile
+    mkdir -p $out/share/fonts/opentype
+    cp fonts/*/desktop/mac/*.otf $out/share/fonts/opentype/
+  '';
+
+  meta = with lib; {
+    description = "IBM Plex Typeface";
+    homepage = https://ibm.github.io/type/;
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [ maintainers.romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cea7a7478add..6aadcc70673f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13558,6 +13558,8 @@ with pkgs;
 
   hanazono = callPackage ../data/fonts/hanazono { };
 
+  ibm-plex = callPackage ../data/fonts/ibm-plex { };
+
   inconsolata = callPackage ../data/fonts/inconsolata {};
   inconsolata-lgc = callPackage ../data/fonts/inconsolata/lgc.nix {};
 
