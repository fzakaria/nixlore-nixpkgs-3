From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] python3Packages.fenics-ffcx: 0.11.0 -> 0.12.0
Date: Tue, 22 Dec 2026 14:24:17 +0000
Message-ID: <605994.patch.4332b3ee87d1@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/4332b3ee87d18ee3937acca54f88fed54382a84b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142417.apSkqMLHVRYAtX7vWzWEASjn6Y1bo7QhtRR7u-QLfLM@z>

Diff: https://github.com/FEniCS/ffcx/compare/v0.11.0...v0.12.0
Changelog: https://github.com/FEniCS/ffcx/releases/tag/v0.12.0
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/development/python-modules/fenics-ffcx/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
index b48a2e848abd..d57744ef9e3b 100644
--- a/pkgs/development/python-modules/fenics-ffcx/default.nix
+++ b/pkgs/development/python-modules/fenics-ffcx/default.nix
@@ -15,20 +15,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-ffcx";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "ffcx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pAnoCLf1ObJ2jDOdQ0cr3qu3z+rNeAVFPnvegp/KqeM=";
+    hash = "sha256-XbDuhOvYySShHUcORQH9RorJ77ZuMZDaMdr4hPrJciI=";
   };
 
-  pythonRelaxDeps = [
-    "fenics-ufl"
-  ];
-
   build-system = [
     setuptools
   ];
