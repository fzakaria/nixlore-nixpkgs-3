From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] font-roboto: init
Date: Wed, 09 Dec 2015 08:52:40 +0000
Message-ID: <11569.patch.e89fd576faf4@nixpkgs.nixlore.dev>
In-Reply-To: <11569@nixpkgs.nixlore.dev>
References: <11569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11569/commits/e89fd576faf48f05a1494e9baab7822dbe4fe306
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/roboto/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/fonts/roboto/default.nix

diff --git a/pkgs/data/fonts/roboto/default.nix b/pkgs/data/fonts/roboto/default.nix
new file mode 100644
index 000000000000..57e4a9b2bc0a
--- /dev/null
+++ b/pkgs/data/fonts/roboto/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "font-roboto";
+  buildInputs = [unzip];
+
+  src = fetchurl {
+    url = "https://material-design.storage.googleapis.com/publish/material_v_4/material_ext_publish/0B0J8hsRkk91LRjU4U1NSeXdjd1U/RobotoTTF.zip";
+    sha256 = "a89ac9f0c925926f3bd7428b441d1ea9b48bc1086c8829d947428ffdce9d94ba";
+  };
+
+  dontBuild = true;
+
+  sourceRoot = "./";
+
+  installPhase =
+    ''
+      mkdir -p $out/share/fonts/roboto
+      cp *.ttf $out/share/fonts/roboto
+    '';
+
+  meta = {
+    description = "Roboto is a neo-grotesque sans-serif typeface family developed 
+    by Google as the system font for its mobile operating system Android.";
+    homepage = https://www.google.com/design/spec/resources/roboto-noto-fonts.html;
+    license = stdenv.lib.licenses.asf20;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 648d2963976a..b36a900fa652 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10749,6 +10749,8 @@ let
 
   font-awesome-ttf = callPackage ../data/fonts/font-awesome-ttf { };
 
+  font-roboto = callPackage ../data/fonts/roboto { };
+
   freefont_ttf = callPackage ../data/fonts/freefont-ttf { };
 
   freepats = callPackage ../data/misc/freepats { };
