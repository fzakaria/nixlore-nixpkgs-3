From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/92] cinny-unwrapped: 5.0.2 -> 5.0.3
Date: Fri, 18 Dec 2026 20:42:51 +0000
Message-ID: <604396.patch.282c276703c7@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/282c276703c74a8b3d6f1788115d4bcbd4801d0c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cinnyapp/cinny/releases/tag/v5.0.3
(cherry picked from commit e129621280a356c2adfcc2b11a974a267647a518)
---
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index ca9f8129b31e..d6a3386fbe74 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -7,17 +7,17 @@
 buildNpmPackage (finalAttrs: {
   pname = "cinny-unwrapped";
   # Remember to update cinny-desktop when bumping this version.
-  version = "5.0.2";
+  version = "5.0.3";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xKZjBNrf5MXoqqMaE2W1pUeckDwSmD6IXDiFI8qnFHU=";
+    hash = "sha256-qojg5Eni/pqwVWIZZo10ZmdD1ZVXnlOW34c6Wn4elK8=";
   };
 
-  npmDepsHash = "sha256-lKqTL/XJlCrpCdfwi8xvPnQ0XaCXalAgFhWEFRQrCvI=";
+  npmDepsHash = "sha256-oJFD5GDemkKL58gyIBSYcoeuf/urpEhCYk8muRuHths=";
 
   # Skip rebuilding native modules since they're not needed for the web app
   npmRebuildFlags = [
