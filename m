From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brmodelo: fix order of hooks in buildPhase
Date: Mon, 14 Dec 2026 14:14:15 +0000
Message-ID: <602337.patch.0d82a91e0df3@nixpkgs.nixlore.dev>
In-Reply-To: <602337@nixpkgs.nixlore.dev>
References: <602337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602337/commits/0d82a91e0df31c291deba773578c3277fe26dd57
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I3c04f4115ee70cf3f3454b7346de26676a6a6964
---
 pkgs/by-name/br/brmodelo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brmodelo/package.nix b/pkgs/by-name/br/brmodelo/package.nix
index 4aeeefd05799..d8c6316f76d2 100644
--- a/pkgs/by-name/br/brmodelo/package.nix
+++ b/pkgs/by-name/br/brmodelo/package.nix
@@ -66,9 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildPhase = ''
-    runHook postBuild
-    ant
     runHook preBuild
+    ant
+    runHook postBuild
   '';
 
   desktopItems = [
