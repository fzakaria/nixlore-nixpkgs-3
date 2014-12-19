From: "Daniel Bergey" <bergey@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add TeX Gyre fonts
Date: Fri, 19 Dec 2014 19:33:43 +0000
Message-ID: <5401.patch.a2db5ebf20bf@nixpkgs.nixlore.dev>
In-Reply-To: <5401@nixpkgs.nixlore.dev>
References: <5401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5401/commits/a2db5ebf20bf3104514033c22155fef3c23e8851
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/gyre/default.nix | 37 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/data/fonts/gyre/default.nix

diff --git a/pkgs/data/fonts/gyre/default.nix b/pkgs/data/fonts/gyre/default.nix
new file mode 100644
index 000000000000..95f6ccd6820a
--- /dev/null
+++ b/pkgs/data/fonts/gyre/default.nix
@@ -0,0 +1,37 @@
+{stdenv, fetchurl, unzip}:
+
+stdenv.mkDerivation rec {
+  name = "gyre-fonts";
+
+  src = fetchurl {
+    url = "http://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg-2.005otf.zip";
+    sha256 = "0kph9l3g7jb2bpmxdbdg5zl56wacmnvdvsdn7is1gc750sqvsn31";
+  };
+
+  buildInputs = [unzip];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp *.otf $out/share/fonts/truetype
+  '';
+
+  meta = {
+    description = "OpenType fonts from the Gyre project, suitable for use with (La)TeX";
+
+    longDescription = ''The Gyre project started in 2006, and will
+    eventually include enhanced releases of all 35 freely available
+    PostScript fonts distributed with Ghostscript v4.00.  These are
+    being converted to OpenType and extended with diacritical marks
+    covering all modern European languages and then some'';
+
+    homepage = "http://www.gust.org.pl/projects/e-foundry/tex-gyre/index_html#Readings";
+
+    # GUST Font License: http://www.gust.org.pl/projects/e-foundry/licenses
+    license = "unknown";
+
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ "Daniel Bergey <bergey@teallabs.org>" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e2abac049bc..81958152bf0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8904,6 +8904,8 @@ let
 
   inherit (gnome3) gsettings_desktop_schemas;
 
+  gyre-fonts = callPackage ../data/fonts/gyre {};
+
   hicolor_icon_theme = callPackage ../data/icons/hicolor-icon-theme { };
 
   inconsolata = callPackage ../data/fonts/inconsolata {};
