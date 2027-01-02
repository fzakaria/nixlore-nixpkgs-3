From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.justnimbus: 0.7.4 -> 0.8.0
Date: Sat, 02 Jan 2027 14:11:08 +0000
Message-ID: <610635.patch.f532b453f828@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/f532b453f828168371e271f1e50d0c51f94998b9
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kvanzuijlen/justnimbus/releases/tag/0.8.0
---
 .../python-modules/justnimbus/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/justnimbus/default.nix b/pkgs/development/python-modules/justnimbus/default.nix
index 3e755bab411d..c0389d3d961f 100644
--- a/pkgs/development/python-modules/justnimbus/default.nix
+++ b/pkgs/development/python-modules/justnimbus/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiomqtt,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
@@ -8,19 +9,22 @@
 
 buildPythonPackage rec {
   pname = "justnimbus";
-  version = "0.7.4";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kvanzuijlen";
     repo = "justnimbus";
     tag = version;
-    hash = "sha256-FsuvpmMWBYI1LheO3NFfCeaW4m3YQ41Tc81TP3gdNqo=";
+    hash = "sha256-mCoHX3m5fNlsSzARHh5AI5m9h1t7HUjkOpdMVQ/hh7g=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ requests ];
+  dependencies = [
+    aiomqtt
+    requests
+  ];
 
   # Module has no tests
   doCheck = false;
