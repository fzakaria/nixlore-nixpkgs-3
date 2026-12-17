From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyduotecno: 2024.10.1 -> 2026.12.4
Date: Thu, 17 Dec 2026 08:05:03 +0000
Message-ID: <603567.patch.59b42927c451@nixpkgs.nixlore.dev>
In-Reply-To: <603567@nixpkgs.nixlore.dev>
References: <603567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603567/commits/59b42927c4518abe22b509f67c134eacba333737
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Cereal2nd/pyDuotecno/releases/tag/2026.12.4
---
 .../development/python-modules/pyduotecno/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyduotecno/default.nix b/pkgs/development/python-modules/pyduotecno/default.nix
index bfa557c2761c..daf4c4b3b4b0 100644
--- a/pkgs/development/python-modules/pyduotecno/default.nix
+++ b/pkgs/development/python-modules/pyduotecno/default.nix
@@ -1,24 +1,31 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  yarl,
 }:
 
 buildPythonPackage rec {
   pname = "pyduotecno";
-  version = "2024.10.1";
+  version = "2026.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cereal2nd";
     repo = "pyDuotecno";
     tag = version;
-    hash = "sha256-I/ZA2ooa6nunUr/4K+FWAGMOdcJDfGzE99jJ8zTe2Po=";
+    hash = "sha256-t0/CIo2vqhyUM2yLzxAAzk8f39n9taGwEZSTOfJr2XU=";
   };
 
   build-system = [ setuptools ];
 
+  dependencies = [
+    aiohttp
+    yarl
+  ];
+
   # Module has no tests
   doCheck = false;
 
