From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] ghostfolio: 3.104.0 -> 3.108.0
Date: Thu, 24 Dec 2026 09:42:00 +0000
Message-ID: <606832.patch.c7e644b26984@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/c7e644b26984c27b0c4c30c20f11e9078165ea11
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094200.Jvq8lMCnYJsVKJ59Y49r9Piv98u9g1y1RFgUJ-uLHjM@z>

(cherry picked from commit bada0546bcaf3fcec269392940f67781eba1bc65)
---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 3183387979c1..f28d20c7182a 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.104.0";
+  version = "3.108.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-te2CMp8ttvE4FKxYiQQcVkpFNzxhIE9I8rC8GTEIUBM=";
+    hash = "sha256-0T15YZUIYXB2NJxpfebsg+b4/9bQySkywGjMdOatNXo=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-KWbXkYJXYoTRkqRmVnWRssWJv1iD33ShrdMf86mgg7A=";
+  npmDepsHash = "sha256-NF0obnFgNvV0pVujHLKtdK/ZwaaoW6Fm27TVX61vhPc=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
