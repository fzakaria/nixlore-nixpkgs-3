From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-heuristic-gc: use finalAttrs
Date: Thu, 31 Dec 2026 01:06:43 +0000
Message-ID: <609663.patch.1415118fc78d@nixpkgs.nixlore.dev>
In-Reply-To: <609663@nixpkgs.nixlore.dev>
References: <609663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609663/commits/1415118fc78dfc66bc19ca0483c590b6d95a9f6c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-heuristic-gc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index 9f2ac13ba62e..a8d5276c5000 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   python3Packages,
 }:
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "nix-heuristic-gc";
   version = "0.7.5";
   pyproject = true;
@@ -15,7 +15,7 @@ python3Packages.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "risicle";
     repo = "nix-heuristic-gc";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-4w3qQIc/sJYAInwisyYVUERJ5o84qPeGQS1XRG6XYhk=";
   };
 
@@ -58,4 +58,4 @@ python3Packages.buildPythonPackage rec {
       me-and
     ];
   };
-}
+})
