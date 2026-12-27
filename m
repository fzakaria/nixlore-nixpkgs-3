From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] scantpaper: add python3Packages.pillow to dependencies
Date: Sun, 27 Dec 2026 08:58:34 +0000
Message-ID: <607963.patch.91dd8c8ed7b7@nixpkgs.nixlore.dev>
In-Reply-To: <607963@nixpkgs.nixlore.dev>
References: <607963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607963/commits/91dd8c8ed7b7ca9d8bfed46122e5f18528b29d16
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imported directly, but not listed in upstream's pyproject.toml, so it
is only picked up indirectly through img2pdf and ocrmypdf.

Reported upstream in https://github.com/carygravel/scantpaper/pull/106.

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 4226cc62c05116efc9fb1705d3cb8342086ec066)
---
 pkgs/by-name/sc/scantpaper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index b59dc70688bf..7a77b50abdae 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -73,6 +73,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     img2pdf
     ocrmypdf
     pikepdf
+    pillow
     pycairo
     pygobject3
     python-iso639
