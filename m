From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.gtile: init at 34
Date: Fri, 01 May 2020 09:24:33 +0000
Message-ID: <86451.patch.2f397e9b20d4@nixpkgs.nixlore.dev>
In-Reply-To: <86451@nixpkgs.nixlore.dev>
References: <86451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86451/commits/2f397e9b20d4120a6cb656805fd0945af3fbe606
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A window tiling extension for Gnome.
---
 .../gnome-3/extensions/gtile/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/gtile/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/gtile/default.nix b/pkgs/desktops/gnome-3/extensions/gtile/default.nix
new file mode 100644
index 000000000000..0dd53922fec9
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/gtile/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, glib }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-gtile";
+  version = "34";
+
+  src = fetchFromGitHub {
+    owner = "gTile";
+    repo = "gTile";
+    rev = "V${version}";
+    sha256 = "1yka4acmrykh4vdd89yvn6yv89c6q16r72lgi3j48my3jghwjiwp";
+  };
+
+  uuid = "gTile@vibou";
+
+  nativeBuildInputs = [ glib ];
+
+  installPhase = ''
+    mkdir -p $out/share/gnome-shell/extensions/$uuid
+    cp -r * $out/share/gnome-shell/extensions/$uuid
+
+    schemadir=${glib.makeSchemaPath "$out" "${pname}-${version}"}
+    mkdir -p $schemadir
+    cp -r $out/share/gnome-shell/extensions/$uuid/schemas/* $schemadir
+  '';
+
+  meta = with stdenv.lib; {
+    description = "GNOME shell extension to move/resize windows on a configurable grid scheme";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.firmero ];
+    homepage = "https://github.com/gTile/gTile";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7dd8d50444d..ecb0a065b1f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24091,6 +24091,7 @@ in
     draw-on-your-screen = callPackage ../desktops/gnome-3/extensions/draw-on-your-screen { };
     drop-down-terminal = callPackage ../desktops/gnome-3/extensions/drop-down-terminal { };
     gsconnect = callPackage ../desktops/gnome-3/extensions/gsconnect { };
+    gtile = callPackage ../desktops/gnome-3/extensions/gtile { };
     icon-hider = callPackage ../desktops/gnome-3/extensions/icon-hider { };
     impatience = callPackage ../desktops/gnome-3/extensions/impatience { };
     mpris-indicator-button = callPackage ../desktops/gnome-3/extensions/mpris-indicator-button { };
