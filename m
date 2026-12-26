From: "Johan" <johman10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestion from @al3xtjames
Date: Sat, 26 Dec 2026 09:03:14 +0000
Message-ID: <607556.patch.42568b23e8c8@nixpkgs.nixlore.dev>
In-Reply-To: <607556@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556/commits/42568b23e8c834920e0b7a63ae0bae988230dfb0
X-GitHub-Login: johman10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex James <git@alextjam.es>
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index 9c584532bcec..abdfd2976bed 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -21,6 +21,8 @@ buildNpmPackage (finalAttrs: {
 
   strictDeps = true;
 
+  env.VERSION = finalAttrs.src.tag;
+
   installPhase = ''
     runHook preInstall
 
