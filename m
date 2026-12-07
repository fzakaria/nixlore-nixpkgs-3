From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbpoll: 1.5.2 -> 1.5.4
Date: Mon, 07 Dec 2026 21:50:41 +0000
Message-ID: <598957.patch.2188227ec29d@nixpkgs.nixlore.dev>
In-Reply-To: <598957@nixpkgs.nixlore.dev>
References: <598957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598957/commits/2188227ec29d2b55dd58ad15679cd26f2bf8792d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/mb/mbpoll/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mb/mbpoll/package.nix b/pkgs/by-name/mb/mbpoll/package.nix
index 5d4c72fda84c..533dec40cd35 100644
--- a/pkgs/by-name/mb/mbpoll/package.nix
+++ b/pkgs/by-name/mb/mbpoll/package.nix
@@ -4,38 +4,33 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
-  fetchpatch,
   libmodbus,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mbpoll";
-  version = "1.5.2";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "epsilonrt";
     repo = "mbpoll";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-rO3j/p7MABlxcwRAZm26u7wgODGFTtetSDhPWPzTuEA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Dzitr5zwkXztRDQ5l0Cb9JRf7sugYPBRKmibREWtfIc=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "cmake4-fix";
-      url = "https://github.com/epsilonrt/mbpoll/commit/baad0efca89f0d8fe370591283d87a6e8e7dee4c.patch?full_index=1";
-      hash = "sha256-QwrfNeGbirYSrXvGI1lItwNBDN2d6VDF8yjvgcGELxE=";
-    })
-  ];
-
   buildInputs = [ libmodbus ];
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Command line utility to communicate with ModBus slave (RTU or TCP)";
     homepage = "https://epsilonrt.fr";
+    changelog = "https://github.com/epsilonrt/mbpoll/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "mbpoll";
