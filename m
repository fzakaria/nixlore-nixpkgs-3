From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adno: fix build
Date: Sat, 26 Dec 2026 09:10:19 +0000
Message-ID: <607559.patch.848b05c427ff@nixpkgs.nixlore.dev>
In-Reply-To: <607559@nixpkgs.nixlore.dev>
References: <607559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607559/commits/848b05c427ffdab1d86352de71b72c8b2ac58637
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ad/adno/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ad/adno/package.nix b/pkgs/by-name/ad/adno/package.nix
index b6079fd63f20..bd8f8ab94869 100644
--- a/pkgs/by-name/ad/adno/package.nix
+++ b/pkgs/by-name/ad/adno/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
+  nodejs_24,
   python3,
 }:
 
@@ -12,6 +13,8 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  nodejs = nodejs_24;
+
   src = fetchFromGitHub {
     owner = "adnodev";
     repo = "adno";
