From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] pythonPackages.nipype: Fix bad definition for py27.
Date: Tue, 16 Jan 2018 03:34:22 +0000
Message-ID: <33916.patch.c3c65597faca@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/c3c65597faca5036cc3969cf81b08a39905d87d9
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nipype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
index e2d5bd582974..42566d99944b 100644
--- a/pkgs/development/python-modules/nipype/default.nix
+++ b/pkgs/development/python-modules/nipype/default.nix
@@ -25,7 +25,7 @@
 , which
 }:
 
-assert !isPy3k -> configparser;
+assert !isPy3k -> configparser != null;
 
 buildPythonPackage rec {
   pname = "nipype";
