From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] pythonPackages.breathe: disable for Python 3.x
Date: Fri, 07 Oct 2016 10:09:07 +0000
Message-ID: <19321.patch.c45fc1371e59@nixpkgs.nixlore.dev>
In-Reply-To: <19321@nixpkgs.nixlore.dev>
References: <19321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19321/commits/c45fc1371e593d5721632d012006cf71021bda62
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a441efcccce769f39714ca008ee1e77682ae43a2)
---
 pkgs/development/python-modules/breathe/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/breathe/default.nix b/pkgs/development/python-modules/breathe/default.nix
index bf53d3302457..f56a36f5ebf1 100644
--- a/pkgs/development/python-modules/breathe/default.nix
+++ b/pkgs/development/python-modules/breathe/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildPythonPackage, docutils, six, sphinx }:
+{ lib, fetchurl, buildPythonPackage, docutils, six, sphinx, isPy3k }:
 
 buildPythonPackage rec {
   name = "breathe-${version}";
@@ -11,6 +11,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ docutils six sphinx ];
 
+  disabled = isPy3k;
+
   meta = {
     homepage = https://github.com/michaeljones/breathe;
     license = lib.licenses.bsd3;
