From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cinny-unwrapped: 5.0.2 -> 5.0.3
Date: Thu, 17 Dec 2026 15:05:05 +0000
Message-ID: <603808.patch.e129621280a3@nixpkgs.nixlore.dev>
In-Reply-To: <603808@nixpkgs.nixlore.dev>
References: <603808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603808/commits/e129621280a356c2adfcc2b11a974a267647a518
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217150505.-JH3QiPVcZ6o-xKxDcSCtoe0KoRRnZRUcfd0OclQnTk@z>

Changelog: https://github.com/cinnyapp/cinny/releases/tag/v5.0.3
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
