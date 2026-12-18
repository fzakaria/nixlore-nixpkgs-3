From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Apply suggestion from @connor-grady
Date: Fri, 18 Dec 2026 02:33:01 +0000
Message-ID: <604033.patch.f2ac432ef467@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/f2ac432ef4678897c583b004ad749fd4c7963c45
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index 5945f034e342..e244da71f92e 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -19,11 +19,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-GAdTaLM+Lb0RKcAzdlU3c9aEttv9533M7dyvQAbKezk=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    # upstream hardcodes "/Users/<user>/Library/Application Support" as the
-    # config dir on darwin, ignoring $XDG_CONFIG_HOME; use the same XDG
-    # directory as the Linux build
-    ./darwin-posix-config.patch
   ];
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
