From: "Okina Matara" <okinan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Added tewisay and it's dependencies: go-runewidth, pflag.
Date: Fri, 05 Jan 2018 11:09:32 +0000
Message-ID: <33457.patch.c3436244141a@nixpkgs.nixlore.dev>
In-Reply-To: <33457@nixpkgs.nixlore.dev>
References: <33457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33457/commits/c3436244141abaa35ec8e05efc81a98f7094f93c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/go-runewidth/default.nix            | 20 +++++++++++++++++++
 pkgs/development/tools/pflag/default.nix      | 20 +++++++++++++++++++
 pkgs/tools/misc/tewisay/default.nix           | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++++++
 4 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/tools/go-runewidth/default.nix
 create mode 100644 pkgs/development/tools/pflag/default.nix
 create mode 100644 pkgs/tools/misc/tewisay/default.nix

diff --git a/pkgs/development/tools/go-runewidth/default.nix b/pkgs/development/tools/go-runewidth/default.nix
new file mode 100644
index 000000000000..358f5d1e7adb
--- /dev/null
+++ b/pkgs/development/tools/go-runewidth/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildGoPackage, fetchgit }:
+
+buildGoPackage rec {
+  name = "go-runewidth-${version}";
+  version = "0.0.2+97311d9";
+  goPackagePath = "github.com/mattn/go-runewidth.git";
+
+  src = fetchgit {
+    url = https://github.com/mattn/go-runewidth.git;
+    rev = "97311d9f7767e3d6f422ea06661bc2c7a19e8a5d";
+    sha256 = "0dxlrzn570xl7gb11hjy1v4p3gw3r41yvqhrffgw95ha3q9p50cg";
+  };
+
+  meta = {
+    description = "Provides functions to get fixed width of the character or string";
+    homepage = https://github.com/mattn/go-runewidth;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.rob ];
+  };
+}
diff --git a/pkgs/development/tools/pflag/default.nix b/pkgs/development/tools/pflag/default.nix
new file mode 100644
index 000000000000..78461c244439
--- /dev/null
+++ b/pkgs/development/tools/pflag/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildGoPackage, fetchgit }:
+
+buildGoPackage rec {
+  name = "pflag-${version}";
+  version = "0.0.1+45c278a";
+  goPackagePath = "github.com/ogier/pflag.git";
+
+  src = fetchgit {
+    url = "https://github.com/ogier/pflag.git";
+    rev = "45c278ab3607870051a2ea9040bb85fcb8557481";
+    sha256 = "0620v75wppfd84d95n312wpngcb73cph4q3ivs1h0waljfnsrd5l";
+  };
+
+  meta = {
+    description = "Drop-in replacement for Go's flag package, implementing POSIX/GNU-style --flags";
+    homepage = https://github.com/ogier/pflag;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.rob ];
+  };
+}
diff --git a/pkgs/tools/misc/tewisay/default.nix b/pkgs/tools/misc/tewisay/default.nix
new file mode 100644
index 000000000000..c43984003d71
--- /dev/null
+++ b/pkgs/tools/misc/tewisay/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildGoPackage, fetchgit, asciidoc, go-runewidth, pflag }:
+
+buildGoPackage rec {
+  name = "tewisay-${version}";
+  version = "0.65+e3fc387";
+  goPackagePath = "github.com/neeee/tewisay";
+
+  src = fetchgit {
+    url = https://github.com/lucy/tewisay.git;
+    rev = "e3fc38737cedb79d93b8cee07207c6c86db4e488";
+    sha256 = "1na3xi4z90v8qydcvd3454ia9jg7qhinciy6kvgyz61q837cw5dk";
+  };
+
+  meta = {
+    description = "Cowsay replacement with unicode and partial ansi escape support";
+    homepage = https://github.com/lucy/tewisay;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.rob ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2074d9986eef..5b715d0989ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2412,6 +2412,8 @@ with pkgs;
 
   go-mtpfs = callPackage ../tools/filesystems/go-mtpfs { };
 
+  go-runewidth = callPackage ../development/tools/go-runewidth { };
+
   go-sct = callPackage ../tools/X11/go-sct { };
 
   # rename to upower-notify?
@@ -4024,6 +4026,8 @@ with pkgs;
 
   pfstools = callPackage ../tools/graphics/pfstools { };
 
+  pflag = callPackage ../development/tools/pflag { };
+
   philter = callPackage ../tools/networking/philter { };
 
   pinentry = pinentry_ncurses.override {
@@ -4756,6 +4760,8 @@ with pkgs;
 
   telepresence = callPackage ../tools/networking/telepresence { };
 
+  tewisay = callPackage ../tools/misc/tewisay { };
+
   texmacs = callPackage ../applications/editors/texmacs {
     tex = texlive.combined.scheme-small;
     extraFonts = true;
