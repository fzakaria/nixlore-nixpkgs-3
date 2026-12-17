From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-unwrapped: 1.167.0 -> 1.167.1
Date: Thu, 17 Dec 2026 11:34:50 +0000
Message-ID: <603644.patch.e0ed38d1051d@nixpkgs.nixlore.dev>
In-Reply-To: <603644@nixpkgs.nixlore.dev>
References: <603644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603644/commits/e0ed38d1051d8baffe8bc9ee3ec6772e811b84d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/element-hq/synapse/blob/v1.167.1/CHANGES.md

Fixes:
GHSA-8rmq-64fp-85fp, GHSA-gww6-985p-v6q7, GHSA-x5rg-w87j-96q7,
GHSA-85qm-j8xp-c5c8, GHSA-5932-7xvf-gh5q, GHSA-g6m5-2jr6-xcjx

(cherry picked from commit 74b897d301b90d55959ded08f85e26923dffd68b)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 8f8443dbf435..f9a6ce2ad462 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.167.0";
+  version = "1.167.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "synapse";
     rev = "v${version}";
-    hash = "sha256-T8VxGB4sRgyBqidCXGJmQBFWgUzNuHHb4z9WAdUMTtA=";
+    hash = "sha256-Yg8vnWTrQAfDNTMPL74Gj7zbAEZFK3DT0GyqsZOrm/M=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ python3Packages.buildPythonApplication rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-y+wJCnLT1o8m0ZZvtEZcdMxXgTkXD6wHTeCPJPlDGUA=";
+    hash = "sha256-Za3ZuZ08GNLtFs7gcBIStIuOATmREPX5gl5id1w3px8=";
   };
 
   build-system =
