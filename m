From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] cloud-init: python -> python2
Date: Sat, 11 Jan 2020 23:14:01 +0000
Message-ID: <77535.patch.02f01bf75aeb@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/02f01bf75aeb93598284f975e343bab58df8c90a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/cloud-init/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
index 580c2f9a01f3..ba96ac619c88 100644
--- a/pkgs/tools/virtualization/cloud-init/default.nix
+++ b/pkgs/tools/virtualization/cloud-init/default.nix
@@ -1,8 +1,8 @@
-{ lib, pythonPackages, fetchurl, cloud-utils }:
+{ lib, python2Packages, fetchurl, cloud-utils }:
 
 let version = "0.7.9";
 
-in pythonPackages.buildPythonApplication {
+in python2Packages.buildPythonApplication {
   pname = "cloud-init";
   inherit version;
   namePrefix = "";
@@ -29,10 +29,10 @@ in pythonPackages.buildPythonApplication {
     sed -i s/argparse// requirements.txt
     '';
 
-  propagatedBuildInputs = with pythonPackages; [ cheetah jinja2 prettytable
+  propagatedBuildInputs = with python2Packages; [ cheetah jinja2 prettytable
     oauthlib pyserial configobj pyyaml requests jsonpatch ];
 
-  checkInputs = with pythonPackages; [ contextlib2 httpretty mock unittest2 ];
+  checkInputs = with python2Packages; [ contextlib2 httpretty mock unittest2 ];
 
   doCheck = false;
 
