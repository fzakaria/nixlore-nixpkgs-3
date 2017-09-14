From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arelle: add py3to2 as a buildInput
Date: Thu, 14 Sep 2017 18:30:25 +0000
Message-ID: <29388.patch.6ac283b185b3@nixpkgs.nixlore.dev>
In-Reply-To: <29388@nixpkgs.nixlore.dev>
References: <29388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29388/commits/6ac283b185b3d164b5dcc912fc4b20e7619aeb11
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arelle/default.nix | 3 ++-
 pkgs/top-level/python-packages.nix                 | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 32c020961f21..2cf14192d09d 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -1,7 +1,7 @@
 { gui ? true,
   buildPythonPackage, fetchFromGitHub, lib,
   sphinx_1_2, lxml, isodate, numpy, pytest,
-  tkinter ? null,
+  tkinter ? null, py3to2,
   ... }:
 
 let
@@ -26,6 +26,7 @@ buildPythonPackage {
   buildInputs = [
     sphinx_1_2
     pytest
+    py3to2
   ];
   propagatedBuildInputs = [
     lxml
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1685dc8339a..ec4a6cbbb7ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -101,7 +101,7 @@ in {
 
   py3to2 = callPackage ../development/python-modules/3to2 { };
   # Left for backwards compatibility
-  "3to2" = callPackage ../development/python-modules/3to2 { };
+  "3to2" = self.py3to2;
 
   aenum = callPackage ../development/python-modules/aenum { };
 
