From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Apply suggestion from @connor-grady
Date: Fri, 18 Dec 2026 02:32:59 +0000
Message-ID: <604033.patch.a27061c1aa71@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/a27061c1aa71459e73da9f636d4c934487912551
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218023259.7JMHET-eehUsJjELC4iursKm9jvljzveqrGZ-HRIAy4@z>

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index b8e99b84020a..449211ae7cfb 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -119,6 +119,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jojosch
     ];
     mainProgram = "jellyfin-mpv-shim";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = with lib.platforms; darwin ++ linux;
   };
 })
