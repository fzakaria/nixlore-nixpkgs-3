From: "Rishab Garg" <mail@rishab-garg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Apply suggestion from @connor-grady
Date: Fri, 18 Dec 2026 02:33:02 +0000
Message-ID: <604033.patch.a819bc9ea5ac@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033/commits/a819bc9ea5ac882b91f5f202d183fc080ae3b051
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Grady <50903811+connor-grady@users.noreply.github.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index e244da71f92e..9c006dc9a012 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -81,7 +81,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
-  dontWrapGApps = true;
+  dontWrapGApps = stdenv.hostPlatform.isLinux;
 
   pythonImportsCheck = [ "jellyfin_mpv_shim" ];
 
