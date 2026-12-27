From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cyberchef: 11.2.0 -> 11.7.0
Date: Sun, 27 Dec 2026 16:19:40 +0000
Message-ID: <608121.patch.567b4684abbe@nixpkgs.nixlore.dev>
In-Reply-To: <608121@nixpkgs.nixlore.dev>
References: <608121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608121/commits/567b4684abbe9735362447ce9f54c18ed0cb229f
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/cy/cyberchef/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index df62b99a20cb..c486ad248e81 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -5,24 +5,20 @@
   fetchFromGitHub,
   makeDesktopItem,
   nix-update-script,
-  nodejs_24,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "cyberchef";
-  version = "11.2.0";
+  version = "11.7.0";
 
   src = fetchFromGitHub {
     owner = "gchq";
     repo = "CyberChef";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T7V+DifT1gwWCQ3JOrXDefFlcewvLHXB6tpElY5xuo4=";
+    hash = "sha256-WGqxq9GEzNo65sAoBzOggd+lRuOl6rgp3Wimomw0+wA=";
   };
 
-  npmDepsHash = "sha256-9F+lCrLocgo8Y2QoHtH/46Ec89WzGrLyEHBBe3pDxP4=";
-
-  # package.json requires node >=24 <25
-  nodejs = nodejs_24;
+  npmDepsHash = "sha256-wY4NafbmkUVzKPiGwf8lHiSP617leix3dGF+q/oTOmw=";
 
   nativeBuildInputs = [ copyDesktopItems ];
 
