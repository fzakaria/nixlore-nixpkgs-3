From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium-vaapi: init
Date: Sun, 12 Apr 2020 13:37:56 +0000
Message-ID: <85076.patch.54d3885e90ae@nixpkgs.nixlore.dev>
In-Reply-To: <85076@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076/commits/54d3885e90ae1f0f63b413f034840ae76c989435
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

provide chromium-vaapi without disabled acceleration for video encoding and decoding
---
 pkgs/applications/networking/browsers/chromium/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                            | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 564e50b86709..6d4a2ab0ea67 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -12,11 +12,11 @@
 , proprietaryCodecs ? true
 , enablePepperFlash ? false
 , enableWideVine ? false
-, useVaapi ? false # test video on radeon, before enabling this
+, useVaapi ? true
 , useOzone ? false
 , cupsSupport ? true
 , pulseSupport ? config.pulseaudio or stdenv.isLinux
-, commandLineArgs ? ""
+, commandLineArgs ? "--disable-accelerated-video-decode --disable-accelerated-video-encode"
 }:
 
 let
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57d1b5a87798..585c5813ed45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18718,6 +18718,8 @@ in
 
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or {});
 
+  chromium-vaapi = chromium.override { commandLineArgs = ""; };
+
   chronos = callPackage ../applications/networking/cluster/chronos { };
 
   chromiumBeta = lowPrio (chromium.override { channel = "beta"; });
