From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.xdg-desktop-portal-pantheon: 8.2.0-unstable-2026-06-04 -> 8.3.0
Date: Mon, 14 Dec 2026 15:19:20 +0000
Message-ID: <602359.patch.77735a0facb6@nixpkgs.nixlore.dev>
In-Reply-To: <602359@nixpkgs.nixlore.dev>
References: <602359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602359/commits/77735a0facb661e7b740a8bda679b26d0d9ed7cf
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/portals/compare/c5f6fa1179bfa51429ddf4b2d268c7f2295dfff8...8.3.0

(cherry picked from commit b2128b9478ba6d87c7c9d6c92b1d3fb2e3da9130)
---
 .../services/xdg-desktop-portal-pantheon/default.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
index ef503785e49b..fb9b38ad73f0 100644
--- a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
+++ b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
@@ -19,15 +19,15 @@
   libx11,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-pantheon";
-  version = "8.2.0-unstable-2026-06-04";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "portals";
-    rev = "c5f6fa1179bfa51429ddf4b2d268c7f2295dfff8";
-    hash = "sha256-gHWvY205Jy69LpNtqCr+prtalf7bSVZ971sGbhMuqnA=";
+    tag = finalAttrs.version;
+    hash = "sha256-V6Y2pFZ6fFU4NAqj8xEP7tw9MhjWycjMx/6rLTPQGbk=";
   };
 
   nativeBuildInputs = [
@@ -65,4 +65,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     teams = [ lib.teams.pantheon ];
   };
-}
+})
