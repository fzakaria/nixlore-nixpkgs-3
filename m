From: "Brandon Dimcheff" <bdimchef-git@wieldim.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firefox: fix gnome printing dialog crash
Date: Fri, 05 May 2017 02:15:47 +0000
Message-ID: <25518.patch.9ce45e44b133@nixpkgs.nixlore.dev>
In-Reply-To: <25518@nixpkgs.nixlore.dev>
References: <25518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25518/commits/9ce45e44b133c42753aba1ecabe97cac011f76f8
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapGappsHook was insufficient to fix a firefox (and firefox-bin) crash
when opening a print dialog without gsettings_desktop_schemas

See #24880 for more discussion.
---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 3 ++-
 pkgs/applications/networking/browsers/firefox/default.nix     | 4 ++--
 pkgs/top-level/all-packages.nix                               | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index b6e8ac10fc9c..13e2e37c1dbd 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -30,6 +30,7 @@
 , libgnome
 , libgnomeui
 , defaultIconTheme
+, gsettings_desktop_schemas
 , mesa
 , nspr
 , nss
@@ -124,7 +125,7 @@ stdenv.mkDerivation {
       stdenv.cc.cc
     ];
 
-  buildInputs = [ wrapGAppsHook gtk3 defaultIconTheme ];
+  buildInputs = [ wrapGAppsHook gtk3 defaultIconTheme gsettings_desktop_schemas ];
 
   # "strip" after "patchelf" may break binaries.
   # See: https://github.com/NixOS/patchelf/issues/10
diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index 3193490b639f..400be05e0094 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -6,7 +6,7 @@
 , cairo, gstreamer, gst-plugins-base, icu, libpng, jemalloc, libpulseaudio
 , autoconf213, which, cargo, rustc
 , writeScript, xidel, common-updater-scripts, coreutils, gnused, gnugrep, curl
-, enableGTK3 ? false, gtk3, wrapGAppsHook
+, enableGTK3 ? false, gtk3, wrapGAppsHook, gsettings_desktop_schemas
 , debugBuild ? false
 , # If you want the resulting program to call itself "Firefox" instead
   # of "Nightly" or whatever, enable this option.  However, those
@@ -45,7 +45,7 @@ common = { pname, version, sha512, updateScript }: stdenv.mkDerivation rec {
       icu libpng jemalloc
       libpulseaudio # only headers are needed
     ]
-    ++ lib.optional enableGTK3 gtk3
+    ++ lib.optionals enableGTK3 [gtk3 gsettings_desktop_schemas]
     ++ lib.optionals (!passthru.ffmpegSupport) [ gstreamer gst-plugins-base ];
 
   nativeBuildInputs =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3318f55a4af0..6e38eef7841e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13791,7 +13791,7 @@ with pkgs;
   firefox-bin-unwrapped = callPackage ../applications/networking/browsers/firefox-bin {
     gconf = pkgs.gnome2.GConf;
     inherit (pkgs.gnome2) libgnome libgnomeui;
-    inherit (pkgs.gnome3) defaultIconTheme;
+    inherit (pkgs.gnome3) defaultIconTheme gsettings_desktop_schemas;
   };
 
   firefox-bin = wrapFirefox firefox-bin-unwrapped {
