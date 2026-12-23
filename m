From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-discord-rpc: 0.7.0 -> 0.8.0
Date: Wed, 23 Dec 2026 22:21:03 +0000
Message-ID: <606671.patch.e51430a123ff@nixpkgs.nixlore.dev>
In-Reply-To: <606671@nixpkgs.nixlore.dev>
References: <606671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606671/commits/e51430a123ff21012af05e34d14e93b0716e712e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/mu/music-discord-rpc/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mu/music-discord-rpc/package.nix b/pkgs/by-name/mu/music-discord-rpc/package.nix
index 37c8dc0671c0..00241f581bfa 100644
--- a/pkgs/by-name/mu/music-discord-rpc/package.nix
+++ b/pkgs/by-name/mu/music-discord-rpc/package.nix
@@ -4,30 +4,37 @@
   fetchFromGitHub,
   pkg-config,
   dbus,
-  openssl,
+  aws-lc,
   stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-discord-rpc";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "patryk-ku";
     repo = "music-discord-rpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X2PIXP5W42ihT50BLApfULQxeUOAqDaNzn9tdxFir3A=";
+    hash = "sha256-gwNAMpzEwOWnBK+k6YS2sKEqbmcrWeGvxabD7s1aGhE=";
   };
 
-  cargoHash = "sha256-ROzRR1wQQNpweFcPzRnOMKjb6HTmViVbFR/zWugSYrU=";
+  cargoHash = "sha256-1E0oF8V24jxHm4AWaQXXFb0/gtyGvE2HG4P50vWFw4o=";
 
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
+    aws-lc
     dbus
-    openssl
+  ];
+
+  checkFlags = [
+    # require network access
+    "--skip=covers::tests::test_deezer_cover_lookup"
+    "--skip=covers::tests::test_itunes_cover_lookup"
+    "--skip=covers::tests::test_musicbrainz_cover_lookup"
   ];
 
   postInstall = ''
