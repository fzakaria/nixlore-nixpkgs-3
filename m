From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vsmartcard-pcsc-relay: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:57:20 +0000
Message-ID: <605554.patch.127abc6a3d2a@nixpkgs.nixlore.dev>
In-Reply-To: <605554@nixpkgs.nixlore.dev>
References: <605554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605554/commits/127abc6a3d2ae34dbec654d6b2b7eee80f0e9f15
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
index db046be77a24..7e7c8002faf9 100644
--- a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
+++ b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
@@ -19,17 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/pcsc-relay";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     libtool
     pkg-config
     help2man
-  ];
-
-  buildInputs = [
-    pcsclite
-    libnfc
     gengetopt
+    # AM_PATH_PYTHON in configure
     (python3.withPackages (
       pp: with pp; [
         pyscard
@@ -41,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
     ))
   ];
 
+  buildInputs = [
+    pcsclite
+    libnfc
+  ];
+
   meta = {
     description = "Relays a smart card using an contact-less interface";
     homepage = "https://frankmorgner.github.io/vsmartcard/pcsc-relay/README.html";
