From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] scantpaper: add python3Packages.pillow to dependencies
Date: Sun, 15 Nov 2026 04:45:20 +0000
Message-ID: <588469.patch.4226cc62c051@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/4226cc62c05116efc9fb1705d3cb8342086ec066
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imported directly, but not listed in upstream's pyproject.toml, so it
is only picked up indirectly through img2pdf and ocrmypdf.

Reported upstream in https://github.com/carygravel/scantpaper/pull/106.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scantpaper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 41b338a2a7a3..66ce549ae6f7 100644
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
