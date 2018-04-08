From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] pythonPackages.hvac: move expression
Date: Sun, 08 Apr 2018 01:05:29 +0000
Message-ID: <38586.patch.2285a4412159@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/2285a441215986d6861f7e89d5ddedcad4e64851
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3394feaeeffdcff4f142d44bdda113e989714ad7)
---
 pkgs/development/python-modules/hvac/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hvac/default.nix b/pkgs/development/python-modules/hvac/default.nix
index 8bc54e9226cf..067b816d58ea 100644
--- a/pkgs/development/python-modules/hvac/default.nix
+++ b/pkgs/development/python-modules/hvac/default.nix
@@ -2,18 +2,15 @@
 
 buildPythonPackage rec {
   pname = "hvac";
-  version = "0.5.0";
+  version = "0.2.15";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2c9308334301daee3b5c6d56a032ca2c81eeb97d2777b73d795e201e8d037687";
+    sha256 = "0qxa4g1ij1bj27mbp8l54lcr7d5krkb2rayisc6shkpf2b51ip4c";
   };
 
   propagatedBuildInputs = [ requests ];
 
-  # Requires running a Vault server
-  doCheck = false;
-
   meta = with lib; {
     description = "HashiCorp Vault API client";
     homepage = https://github.com/ianunruh/hvac;
