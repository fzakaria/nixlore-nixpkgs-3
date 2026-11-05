From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] casadi: 3.8.1 -> 3.8.2
Date: Thu, 05 Nov 2026 19:58:44 +0000
Message-ID: <583763.patch.3832d4b7643f@nixpkgs.nixlore.dev>
In-Reply-To: <583763@nixpkgs.nixlore.dev>
References: <583763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583763/commits/3832d4b7643f882b3cda097cd0897c870870dfb3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105195844.NDDzWzyC4RuHrq_t7oDt2R4EanIYrh22KMC7o8EFuXQ@z>

Diff: https://github.com/casadi/casadi/compare/3.8.1...3.8.2

Changelog: https://github.com/casadi/casadi/releases/tag/3.8.2
---
 pkgs/by-name/ca/casadi/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index c4dc88d6d457..9f7c8f47a425 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -10,7 +10,6 @@
   cplex,
   fatrop,
   fetchFromGitHub,
-  fetchpatch2,
   gurobi,
   highs,
   hpipm,
@@ -38,25 +37,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "casadi";
-  version = "3.8.1";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "casadi";
     repo = "casadi";
     tag = finalAttrs.version;
-    hash = "sha256-GY7Dyt53QE3+/aPB5oDRfZzpRLqKTGrxrmvihq4YJ2o=";
+    hash = "sha256-X14al1DHrD/yl7ItozSzM39RIsOq9lLuFcDh2tHL/us=";
   };
 
-  # fix python build
-  # ref. https://github.com/casadi/casadi/pull/4418 merged upstream
-  patches = lib.optionals pythonSupport [
-    (fetchpatch2 {
-      name = "add-missing-stub-guards.patch";
-      url = "https://github.com/casadi/casadi/commit/fc4b71177089c2fabbfc3a41dca8a6e40a0a81f4.patch?full_index=1";
-      hash = "sha256-/T9Fof36l/wEeKusI1teCcrax3Zg+fhpteBwnVjWr0o=";
-    })
-  ];
-
   postPatch = ''
     # fix case of hpipmConfig.cmake
     substituteInPlace CMakeLists.txt --replace-fail \
