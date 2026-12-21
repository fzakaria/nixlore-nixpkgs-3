From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pulseaudio-module-xrdp: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:49:20 +0000
Message-ID: <605510.patch.c15a2f4d270a@nixpkgs.nixlore.dev>
In-Reply-To: <605510@nixpkgs.nixlore.dev>
References: <605510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605510/commits/c15a2f4d270ad414b946d07bc9aabdd821f52efe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
index 2d8f61780942..c63be31937a8 100644
--- a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
@@ -2,8 +2,10 @@
   stdenv,
   fetchFromGitHub,
   lib,
+  bashNonInteractive,
   pulseaudio,
   autoreconfHook,
+  libtool,
   pkg-config,
   nixosTests,
   gitUpdater,
@@ -41,9 +43,17 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+  ];
+
+  buildInputs = [
+    bashNonInteractive # Shebang of pulseaudio_xrdp_init
+    libtool # ltdl.h, included by pulsecore/module.h
     pulseaudio.dev
   ];
 
