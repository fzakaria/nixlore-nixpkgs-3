From: =?utf-8?q?Tim_J=C3=A4ger?= <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added Gillius LaTeX font
Date: Tue, 22 Sep 2015 10:13:02 +0000
Message-ID: <9999.patch.75272d692c99@nixpkgs.nixlore.dev>
In-Reply-To: <9999@nixpkgs.nixlore.dev>
References: <9999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9999/commits/75272d692c99c3f7d28f4086661ba7ef4cefe6ef
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                 |  1 +
 pkgs/data/fonts/gillius/default.nix | 36 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/data/fonts/gillius/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 121fca951642..58fdf30069ce 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -134,6 +134,7 @@
   jefdaj = "Jeffrey David Johnson <jefdaj@gmail.com>";
   jfb = "James Felix Black <james@yamtime.com>";
   jgeerds = "Jascha Geerds <jg@ekby.de>";
+  jgertm = "Tim Jaeger <jger.tm@gmail.com>";
   jirkamarsik = "Jirka Marsik <jiri.marsik89@gmail.com>";
   joachifm = "Joachim Fasting <joachifm@fastmail.fm>";
   joamaki = "Jussi Maki <joamaki@gmail.com>";
diff --git a/pkgs/data/fonts/gillius/default.nix b/pkgs/data/fonts/gillius/default.nix
new file mode 100644
index 000000000000..7052ba7f82fe
--- /dev/null
+++ b/pkgs/data/fonts/gillius/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation {
+  name = "gillius-2013.11.03";
+
+  src = fetchurl {
+    url = "http://mirrors.ctan.org/install/fonts/gillius.tds.zip";
+    sha256 = "d031817f2ff973c0ceec49de2faafdf25e5b226c617139c0a2d92992874d2ee9";
+  };
+
+  buildInputs = [unzip];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/texmf-dist/fonts/opentype
+    mkdir -p $out/share/fonts/opentype
+
+    cp -r ./* $out/texmf-dist/
+    cp -r fonts/{opentype,type1} $out/share/fonts/
+
+    ln -s $out/texmf* $out/share/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.1001fonts.com/gillius-adf-font.html";
+    license = licenses.gpl2Plus;
+    description = "Gillius font";
+    longDescription = ''
+      Gillius is a font that resembles that humanist sans-serif Gill Sans,
+      designed by Eric Gill in 1926.
+    '';
+    maintainers = [ maintainers.jgertm ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3990a1f63260..62f391d6245b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10395,6 +10395,8 @@ let
 
   geolite-legacy = callPackage ../data/misc/geolite-legacy { };
 
+  gillius = callPackage ../data/fonts/gillius { };
+
   gohufont = callPackage ../data/fonts/gohufont { };
 
   gnome_user_docs = callPackage ../data/documentation/gnome-user-docs { };
