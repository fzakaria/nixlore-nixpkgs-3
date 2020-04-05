From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/50] gnuradio: make plugins via gnuradio.plugins. attr
Date: Sun, 05 Apr 2020 21:49:05 +0000
Message-ID: <84401.patch.630bc3f9644f@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/630bc3f9644f585f14d544c715e390f2bccec86a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 14 ++++++++++--
 pkgs/applications/radio/gnuradio/wrapper.nix |  4 +++-
 pkgs/top-level/aliases.nix                   | 24 ++++++++++----------
 pkgs/top-level/all-packages.nix              | 12 ----------
 4 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 274eb3d1def8..f2aae127c789 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -23,13 +23,23 @@ rec {
   # To be used as a library - no gui components are installed
   gnuradio3_7-no-gui = unwrapped3_7-no-gui;
   gnuradio3_7 = callPackage ./wrapper.nix {
+    plugins = plugins3_7;
     unwrapped = unwrapped3_7;
     python = python2;
   };
   gnuradio3_7-with-packages = callPackage ./wrapper.nix {
+    plugins = plugins3_7;
     unwrapped = unwrapped3_7;
     python = python2;
-    # TODO
-    # extraPackages = []
+    # TODO: test
+    # extraPackages = plugins3_7
+  };
+  plugins3_7 = {
+    ais = callPackage ./plugins/ais.nix { gnuradio = unwrapped3_7; };
+    gsm = callPackage ./plugins/gsm.nix { gnuradio = unwrapped3_7; };
+    rds = callPackage ./plugins/rds.nix { gnuradio = unwrapped3_7; };
+    nacl = callPackage ./plugins/nacl.nix { gnuradio = unwrapped3_7; };
+    limesdr = callPackage ./plugins/limesdr.nix { gnuradio = unwrapped3_7; };
+    osmosdr = callPackage ./plugins/osmosdr.nix { gnuradio = unwrapped3_7; };
   };
 }
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index b6fddc55e0f0..22a33ad2b105 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -3,8 +3,9 @@
 , makeWrapper
 , file
 , python
+, plugins # available plugins
 , extraPythonPackages ? []
-, extraPaths ? []
+, extraPaths ? [] # plugins to add
 }:
 
 symlinkJoin rec {
@@ -23,6 +24,7 @@ symlinkJoin rec {
   nativeBuildInputs = [ makeWrapper pythonEnv file ];
   passthru = {
     inherit unwrapped;
+    inherit plugins;
   };
 
   postBuild = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dafd27b158f5..09784179eb57 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -158,18 +158,18 @@ mapAliases ({
   gnome-themes-standard = gnome-themes-extra; # added 2018-03-14
   gnome_doc_utils = gnome-doc-utils; # added 2018-02-25
   gnome_themes_standard = gnome-themes-standard; # added 2018-02-25
-  gnuradio-nacl = throw "Please use gnuradio.nacl"; # added 2020-04-04
-  gr-nacl = throw "Please use gnuradio.nacl"; # added 2020-04-04
-  gnuradio-gsm = throw "Please use gnuradio.gsm"; # added 2020-04-04
-  gr-gsm = throw "Please use gnuradio.gsm"; # added 2020-04-04
-  gnuradio-ais = throw "Please use gnuradio.ais"; # added 2020-04-04
-  gr-ais = throw "Please use gnuradio.ais"; # added 2020-04-04
-  gnuradio-limesdr = throw "Please use gnuradio.limesdr"; # added 2020-04-04
-  gr-limesdr = throw "Please use gnuradio.limesdr"; # added 2020-04-04
-  gnuradio-rds = throw "Please use gnuradio.rds"; # added 2020-04-04
-  gr-rds = throw "Please use gnuradio.rds"; # added 2020-04-04
-  gnuradio-osmosdr = throw "Please use gnuradio.osmosdr"; # added 2020-04-04
-  gr-osmosdr = throw "Please use gnuradio.osmosdr"; # added 2020-04-04
+  gnuradio-nacl = throw "Please use gnuradio.plugins.nacl"; # added 2020-04-04
+  gr-nacl = throw "Please use gnuradio.plugins.nacl"; # added 2020-04-04
+  gnuradio-gsm = throw "Please use gnuradio.plugins.gsm"; # added 2020-04-04
+  gr-gsm = throw "Please use gnuradio.plugins.gsm"; # added 2020-04-04
+  gnuradio-ais = throw "Please use gnuradio.plugins.ais"; # added 2020-04-04
+  gr-ais = throw "Please use gnuradio.plugins.ais"; # added 2020-04-04
+  gnuradio-limesdr = throw "Please use gnuradio.plugins.limesdr"; # added 2020-04-04
+  gr-limesdr = throw "Please use gnuradio.plugins.limesdr"; # added 2020-04-04
+  gnuradio-rds = throw "Please use gnuradio.plugins.rds"; # added 2020-04-04
+  gr-rds = throw "Please use gnuradio.plugins.rds"; # added 2020-04-04
+  gnuradio-osmosdr = throw "Please use gnuradio.plugins.osmosdr"; # added 2020-04-04
+  gr-osmosdr = throw "Please use gnuradio.plugins.osmosdr"; # added 2020-04-04
   gnustep-make = gnustep.make; # added 2016-7-6
   go-pup = pup; # added 2017-12-19
   gobjectIntrospection = gobject-introspection; # added 2018-12-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d62d8d0df0ed..9bab3726be1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19298,18 +19298,6 @@ in
 
   grandorgue = callPackage ../applications/audio/grandorgue { };
 
-  gr-nacl = callPackage ../applications/radio/gnuradio/nacl.nix { };
-
-  gr-gsm = callPackage ../applications/radio/gnuradio/gsm.nix { };
-
-  gr-ais = callPackage ../applications/radio/gnuradio/ais.nix { };
-
-  gr-limesdr = callPackage ../applications/radio/gnuradio/limesdr.nix { };
-
-  gr-rds = callPackage ../applications/radio/gnuradio/rds.nix { };
-
-  gr-osmosdr = callPackage ../applications/radio/gnuradio/osmosdr.nix { };
-
   goldendict = libsForQt5.callPackage ../applications/misc/goldendict {
     inherit (darwin) libiconv;
   };
