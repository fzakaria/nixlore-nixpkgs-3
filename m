From: "Andrew Swanson" <a.swan89@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] updated hangups expression to reflect standards
Date: Thu, 01 Mar 2018 21:29:08 +0000
Message-ID: <36189.patch.726dda6065e2@nixpkgs.nixlore.dev>
In-Reply-To: <36189@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189/commits/726dda6065e22720d1e91c2936c870d969c42fd1
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/hangups/default.nix    | 71 ++++++-------------
 1 file changed, 21 insertions(+), 50 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
index d5c99f9cf396..52aebc775739 100644
--- a/pkgs/applications/networking/instant-messengers/hangups/default.nix
+++ b/pkgs/applications/networking/instant-messengers/hangups/default.nix
@@ -1,65 +1,36 @@
 { pkgs, stdenv, python3 }:
 let 
   packageOverrides = self: super:{
-    ConfigArgParse = python3.pkgs.buildPythonPackage rec {
-      src = python3.pkgs.fetchPypi {
-        pname = "ConfigArgParse";
-        version = "0.11.0";
+
+    ConfigArgParse = super.ConfigArgParse.overridePythonAttrs (oldAttrs: rec {
+      version = "0.11.0";
+      src = oldAttrs.src.override {
+        inherit version; 
         sha256 = "12dcl0wdsjxgphxadyz9bdzbvlwfaqgvba9s59ghajw4yqiyi2kc";
       };
-      name = "configargparse-0.11.0";
-    };
-    aiohttp = python3.pkgs.buildPythonPackage rec {
-      src = python3.pkgs.fetchPypi {
-        pname = "aiohttp";
-        version = "2.3.10";
+    });
+
+    aiohttp = super.aiohttp.overridePythonAttrs (oldAttrs: rec {
+      version = "2.3.10";
+      src = oldAttrs.src.override {
+        inherit version;
         sha256 = "0r0955ar0yiwbp3war35z8zncs01nq84wdwk0v3s8f547dcadpca";
       };
-      propagatedBuildInputs = [
-        pythonPackages.async-timeout
-        pythonPackages.chardet
-        pythonPackages.multidict
-        pythonPackages.yarl
-        pythonPackages.idna-ssl
-      ];
-      doCheck = false; 
-      name = "aiohttp-2.3.10";
-    }; 
-    ReParser = python3.pkgs.buildPythonPackage rec {
-      src = python3.pkgs.fetchPypi {
-        pname = "ReParser";
-        version = "1.4.3";
-        sha256 = "0nniqb69xr0fv7ydlmrr877wyyjb61nlayka7xr08vlxl9caz776";
-      };
-      name = "ReParser=1.4.3";
-    };
-    readlike = python3.pkgs.buildPythonPackage rec {
-      src = python3.pkgs.fetchPypi {
-        pname = "readlike";
-        version = "0.1.2";
-        sha256 = "1ck65ycw51f4xnbh4sg9axgbl81q3azpzvd5f2nvrv2fla9m8r08";
-      };
-      name = "readlike-0.1.2";
-    };  
-    MechanicalSoup = python3.pkgs.buildPythonPackage rec {
+    }); 
+
+    MechanicalSoup = super.MechanicalSoup.overridePythonAttrs (oldAttrs: rec {
+      version = "0.6.0";
       src = pkgs.fetchurl {
         url = "mirror://pypi/M/MechanicalSoup/MechanicalSoup-0.6.0.zip";
         sha256 = "0ka3nximli7wcpy381grn6d75fnpf91050iwdcj4shf53z0m1fg2";
       };
-      propagatedBuildInputs = [
-        pythonPackages.requests
-        pythonPackages.beautifulsoup4
-      ];
-      doCheck = false;
-      name = "MechanicalSoup-0.6.0";
-    }; 
+    }); 
   };
   pythonPackages = (python3.override { inherit packageOverrides;}).pkgs;
 
-in python3.pkgs.buildPythonPackage rec {
+in python3.pkgs.buildPythonApplication rec {
   pname = "hangups";
   version = "0.4.4";
-  name = "${pname}-${version}";
 
   propagatedBuildInputs = with pythonPackages; [ 
     ConfigArgParse 
@@ -73,16 +44,16 @@ in python3.pkgs.buildPythonPackage rec {
     MechanicalSoup
   ];
 
-  src = python3.pkgs.fetchPypi {
+  src = pythonPackages.fetchPypi {
     inherit pname version;
     sha256 = "1sm8c9mfcdyhlb6k2cq1r4j3zpc4z47z7zs8yycmf45nmv0vg0h9";
   };
  
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
-    description = "the first third-party instant messaging client for Google Hangouts";
-    homepage = http://hangups.readthedocs.io/en/latest/;
+    description = "The first third-party instant messaging client for Google Hangouts";
+    homepage = http://github.com/tdryer/hangups;
     license = licenses.mit;
   };
 }
