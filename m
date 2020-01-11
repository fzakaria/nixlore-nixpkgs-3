From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 10:43:17 +0000
Message-ID: <77507.patch.c769aebb4d10@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507/commits/c769aebb4d104907f79f1f990fd860292e238e58
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix    |  5 +++
 .../networking/browsers/firefox/packages.nix  | 33 +++++++++++++++++--
 2 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 740d05ba0468..ebcecfe93371 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -282,6 +282,11 @@ stdenv.mkDerivation (rec {
     "--enable-bundled-fonts"
   ])
 
+  ++ lib.optionals (isTorBrowserLike && lib.versionAtLeast tbversion "9") ([
+      "--enable-proxy-bypass-protection"
+      "MOZ_TELEMETRY_REPORTING="
+  ])
+
   ++ flag alsaSupport "alsa"
   ++ flag pulseaudioSupport "pulseaudio"
   ++ flag ffmpegSupport "ffmpeg"
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index eaa54259d053..798e9533d1d4 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -1,4 +1,4 @@
-{ lib, callPackage, fetchurl, fetchFromGitHub, overrideCC, gccStdenv, gcc6 }:
+{ lib, callPackage, fetchurl, fetchpatch, fetchFromGitHub, overrideCC, gccStdenv, gcc6 }:
 
 let
 
@@ -289,6 +289,35 @@ in rec {
     meta.knownVulnerabilities = [ "Support ended around October 2019." ];
   };
 
-  tor-browser = tor-browser-8-5;
+  tor-browser-9-0 = tbcommon {
+    ffversion = "68.4.1esr";
+    tbversion = "9.0.4";
+
+    # FIXME: fetchFromGitHub is not ideal, unpacked source is >900Mb
+    src = fetchFromGitHub {
+      owner = "SLNOS";
+      repo  = "tor-browser";
+      # branch "tor-browser-68.4.1esr-9.0-1-slnos"
+      rev   = "04e6899d28554656b18be5e02bfe58d4e430161b";
+      fetchSubmodules = true;
+      sha256 = "0vzkrs69agq4v89hz05mbz70hdh05qjf5z5j5i0ynkvn5n4a1w9f";
+    };
+
+    # tor-browser versions > 9.0 integrate tor-launcher and tor-button, which this derivation does not need
+    # but disabling it with the following configure flag does not actually work, hence the rather hacky patch
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/SLNOS/tor-browser/commit/87c24c7709e2c7657f8a304635e7fb18429229de.patch";
+        sha256 = "1x5w3854w8ngms8kip8pwf621r1b4z4jm03s3j50nxi382gpdmn0";
+      })
+    ];
+
+    extraConfigureFlags = [
+      "--disable-tor-launcher"
+    ];
+
+  };
+
+  tor-browser = tor-browser-9-0;
 
 })
