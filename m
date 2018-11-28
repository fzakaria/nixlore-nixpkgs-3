From: "rht" <rhtbot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Wed, 28 Nov 2018 23:48:50 +0000
Message-ID: <51195.patch.bf45a50e099c@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195/commits/bf45a50e099cf98ad61dde59ed7ca9fbf36d3f63
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   | 21 +++++++++++++++++--
 .../networking/browsers/chromium/default.nix  |  3 ++-
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index aa59daa168e2..e5f3eb3b9c2a 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -1,4 +1,4 @@
-{ stdenv, llvmPackages, gn, ninja, which, nodejs, fetchurl, fetchpatch, gnutar
+{ stdenv, llvmPackages, gn, ninja, which, nodejs, fetchurl, fetchpatch, fetchgit, gnutar
 
 # default dependencies
 , bzip2, flac, speex, libopus
@@ -28,6 +28,7 @@
 , proprietaryCodecs ? true
 , cupsSupport ? true
 , pulseSupport ? false, libpulseaudio ? null
+, ungoogled ? false
 
 , upstream-info
 }:
@@ -162,7 +163,23 @@ let
                 postFetch = "substituteInPlace $out --replace __aarch64__ SK_CPU_ARM64";
                 sha256    = "018fbdzyw9rvia8m0qkk5gv8q8gl7x34rrjbn7mi1fgxdsayn22s";
               }
-            );
+           ) ++ optional ungoogled
+             (fetchgit {
+               url    = "https://github.com/Eloston/ungoogled-chromium.git";
+               rev    = "70.0.3538.110-2";
+               sha256 = "1mj7b2wm87s5vv0d4s00570drvfz8yf2hdbgqhrh5hfdjbp7sfll";
+               postFetch = ''
+                 rm -r $out/patches/debian_buster \
+                       $out/patches/debian_stretch \
+                       $out/patches/opensuse \
+                       $out/patches/ubuntu
+                 # sort according to https://github.com/Eloston/ungoogled-chromium/blob/master/config_bundles/common/patch_order.list
+                 mv $out/patches/inox-patchset $out/patches/1inox-patchset
+                 mv $out/patches/iridium-browser $out/patches/2iridium-browser
+                 mv $out/patches/ungoogled-chromium $out/patches/3ungoogled-chromium
+                 mv $out/patches/bromite $out/patches/4bromite
+               '';
+             });
 
     postPatch = ''
       # We want to be able to specify where the sandbox is via CHROME_DEVEL_SANDBOX
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 88b0a89db4b1..4fed0427b13f 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -12,6 +12,7 @@
 , cupsSupport ? true
 , pulseSupport ? false
 , commandLineArgs ? ""
+, ungoogled ? false
 }:
 
 assert stdenv.cc.isClang -> (stdenv == llvmPackages.stdenv);
@@ -26,7 +27,7 @@ let
     mkChromiumDerivation = callPackage ./common.nix {
       inherit enableNaCl gnomeSupport gnome
               gnomeKeyringSupport proprietaryCodecs cupsSupport pulseSupport
-              enableWideVine;
+              enableWideVine ungoogled;
     };
 
     browser = callPackage ./browser.nix { inherit channel; };
