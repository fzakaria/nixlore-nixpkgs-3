From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/88] libretro.mame2015: fix build on darwin
Date: Sun, 04 Oct 2026 18:44:09 +0000
Message-ID: <570239.patch.45c4996a084e@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/45c4996a084e638e215a04490f38af16c05d86fa
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/mame2015.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2015.nix b/pkgs/by-name/li/libretroPackages/cores/mame2015.nix
index 5908e77dc348..dbfbc907bcbc 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2015.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2015.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   alsa-lib,
   fetchFromGitHub,
   mkLibretroCore,
@@ -18,7 +19,7 @@ mkLibretroCore {
 
   makeFlags = [ "PYTHON=python3" ];
   extraNativeBuildInputs = [ python3 ];
-  extraBuildInputs = [ alsa-lib ];
+  extraBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
   makefile = "Makefile";
   # Build failures when this is set to a bigger number
   env.NIX_BUILD_CORES = 8;
