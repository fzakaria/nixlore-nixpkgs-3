From: "Jeff Zellner" <jeffz@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add hack font
Date: Sun, 30 Aug 2015 01:28:18 +0000
Message-ID: <9545.patch.ed16084523f9@nixpkgs.nixlore.dev>
In-Reply-To: <9545@nixpkgs.nixlore.dev>
References: <9545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9545/commits/ed16084523f98d4a4e9089b4655ed9451b520865
X-GitHub-Login: sofuture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/hack-ttf/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  6 ++++--
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/data/fonts/hack-ttf/default.nix

diff --git a/pkgs/data/fonts/hack-ttf/default.nix b/pkgs/data/fonts/hack-ttf/default.nix
new file mode 100644
index 000000000000..23fa86ea5977
--- /dev/null
+++ b/pkgs/data/fonts/hack-ttf/default.nix
@@ -0,0 +1,25 @@
+{stdenv, fetchurl, unzip}:
+
+stdenv.mkDerivation rec {
+  name = "hack-ttf";
+
+  src = fetchurl {
+    url = "https://github.com/chrissimpkins/Hack/releases/download/v2.010/Hack-v2_010-ttf.zip";
+    sha256 = "14w4bs9sf2fj68yyingj9490yz88ic9zqvzngnlxvz2l67y851yj";
+  };
+
+  buildInputs = [ unzip ];
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    unzip ${src}
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+  '';
+
+  meta = {
+    description = "TrueType version of the Hack font";
+    homepage = http://sourcefoundry.org/hack/;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b101735627bd..3b5319bcc6c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6272,8 +6272,8 @@ let
   freealut = callPackage ../development/libraries/freealut { };
 
   freeglut = callPackage ../development/libraries/freeglut { };
-  
-  freenect = callPackage ../development/libraries/freenect { 
+
+  freenect = callPackage ../development/libraries/freenect {
       inherit (xlibs) libXi libXmu;
   };
 
@@ -10534,6 +10534,8 @@ let
 
   gyre-fonts = callPackage ../data/fonts/gyre {};
 
+  hack-ttf = callPackage ../data/fonts/hack-ttf {};
+
   hicolor_icon_theme = callPackage ../data/icons/hicolor-icon-theme { };
 
   inconsolata = callPackage ../data/fonts/inconsolata {};
