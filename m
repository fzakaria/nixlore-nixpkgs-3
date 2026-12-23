From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.easy-floorplan: 3.4.0 -> 3.5.0
Date: Wed, 23 Dec 2026 21:22:16 +0000
Message-ID: <606643.patch.556fcf6d2122@nixpkgs.nixlore.dev>
In-Reply-To: <606643@nixpkgs.nixlore.dev>
References: <606643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606643/commits/556fcf6d2122dc126023ce5ae03eae6674f4bdd5
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irori-org/easy-floorplan/compare/v3.4.0...v3.5.0

Changelog: https://github.com/irori-org/easy-floorplan/blob/v3.5.0/CHANGELOG.md
---
 .../custom-lovelace-modules/easy-floorplan/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
index 97689707d78d..7e6fd27d0285 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "easy-floorplan";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
-    owner = "nicosandller";
+    owner = "irori-org";
     repo = "easy-floorplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nvj0DcPXt5fJ3+jZS3TCBf4PRuvyP/Rbow808w8UZss=";
+    hash = "sha256-0ot0RG6qOvCQqDJ3MKy2zgPnLxKEXpCJY3D9CFkgynY=";
   };
 
   npmDepsHash = "sha256-hY9YRAac/gr2iOQD5ionYKh1mCh4tgXGIpXjFPjcHeE=";
@@ -30,8 +30,8 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Interactive Home Assistant floorplan card with a visual drag-and-drop editor";
-    homepage = "https://github.com/nicosandller/easy-floorplan";
-    changelog = "https://github.com/nicosandller/easy-floorplan/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/irori-org/easy-floorplan";
+    changelog = "https://github.com/irori-org/easy-floorplan/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ rhoriguchi ];
     platforms = lib.platforms.all;
