From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tomlkit: 0.15.2 -> 0.15.3
Date: Wed, 25 Nov 2026 22:44:06 +0000
Message-ID: <593327.patch.c49a3928af54@nixpkgs.nixlore.dev>
In-Reply-To: <593327@nixpkgs.nixlore.dev>
References: <593327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593327/commits/c49a3928af541259761d26ceb59178c7635d119a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125224406.ySgeuN9XplGAU782KKTZwsL8T7YdHllYK9pKjly523s@z>

Changelog: https://github.com/python-poetry/tomlkit/blob/0.15.3/CHANGELOG.md
---
 pkgs/development/python-modules/tomlkit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index 69833309102f..17bd6c03233a 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tomlkit";
-  version = "0.15.2";
+  version = "0.15.3";
   pyproject = true;
 
-  # github fetcher causes infinite recursion via gtk-doc
+  # github fetcher with `fetchSubmodules = true` causes infinite recursion via gtk-doc
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-g+MnVbodINk0C9Bp7pfp9iMrojRrY//LpCXeAffjJ6Y=";
+    hash = "sha256-s8MCDsGkvUadEuMftNqTjn9rp1jNvsP9kEfbYxIOr4E=";
   };
 
   build-system = [ poetry-core ];
