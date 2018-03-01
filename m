From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] working build of hangups
Date: Thu, 01 Mar 2018 21:28:59 +0000
Message-ID: <36189.patch.89db75b15a65@nixpkgs.nixlore.dev>
In-Reply-To: <36189@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189/commits/89db75b15a65c92ae115fb4e1a84722886253062
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/hangups/default.nix    | 88 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/hangups/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
new file mode 100644
index 000000000000..d5c99f9cf396
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/hangups/default.nix
@@ -0,0 +1,88 @@
+{ pkgs, stdenv, python3 }:
+let 
+  packageOverrides = self: super:{
+    ConfigArgParse = python3.pkgs.buildPythonPackage rec {
+      src = python3.pkgs.fetchPypi {
+        pname = "ConfigArgParse";
+        version = "0.11.0";
+        sha256 = "12dcl0wdsjxgphxadyz9bdzbvlwfaqgvba9s59ghajw4yqiyi2kc";
+      };
+      name = "configargparse-0.11.0";
+    };
+    aiohttp = python3.pkgs.buildPythonPackage rec {
+      src = python3.pkgs.fetchPypi {
+        pname = "aiohttp";
+        version = "2.3.10";
+        sha256 = "0r0955ar0yiwbp3war35z8zncs01nq84wdwk0v3s8f547dcadpca";
+      };
+      propagatedBuildInputs = [
+        pythonPackages.async-timeout
+        pythonPackages.chardet
+        pythonPackages.multidict
+        pythonPackages.yarl
+        pythonPackages.idna-ssl
+      ];
+      doCheck = false; 
+      name = "aiohttp-2.3.10";
+    }; 
+    ReParser = python3.pkgs.buildPythonPackage rec {
+      src = python3.pkgs.fetchPypi {
+        pname = "ReParser";
+        version = "1.4.3";
+        sha256 = "0nniqb69xr0fv7ydlmrr877wyyjb61nlayka7xr08vlxl9caz776";
+      };
+      name = "ReParser=1.4.3";
+    };
+    readlike = python3.pkgs.buildPythonPackage rec {
+      src = python3.pkgs.fetchPypi {
+        pname = "readlike";
+        version = "0.1.2";
+        sha256 = "1ck65ycw51f4xnbh4sg9axgbl81q3azpzvd5f2nvrv2fla9m8r08";
+      };
+      name = "readlike-0.1.2";
+    };  
+    MechanicalSoup = python3.pkgs.buildPythonPackage rec {
+      src = pkgs.fetchurl {
+        url = "mirror://pypi/M/MechanicalSoup/MechanicalSoup-0.6.0.zip";
+        sha256 = "0ka3nximli7wcpy381grn6d75fnpf91050iwdcj4shf53z0m1fg2";
+      };
+      propagatedBuildInputs = [
+        pythonPackages.requests
+        pythonPackages.beautifulsoup4
+      ];
+      doCheck = false;
+      name = "MechanicalSoup-0.6.0";
+    }; 
+  };
+  pythonPackages = (python3.override { inherit packageOverrides;}).pkgs;
+
+in python3.pkgs.buildPythonPackage rec {
+  pname = "hangups";
+  version = "0.4.4";
+  name = "${pname}-${version}";
+
+  propagatedBuildInputs = with pythonPackages; [ 
+    ConfigArgParse 
+    requests
+    aiohttp
+    ReParser
+    appdirs
+    urwid
+    protobuf3_1
+    readlike
+    MechanicalSoup
+  ];
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "1sm8c9mfcdyhlb6k2cq1r4j3zpc4z47z7zs8yycmf45nmv0vg0h9";
+  };
+ 
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "the first third-party instant messaging client for Google Hangouts";
+    homepage = http://hangups.readthedocs.io/en/latest/;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62a9e9714d92..06cf0ec54919 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20050,6 +20050,8 @@ with pkgs;
   dpkg = callPackage ../tools/package-management/dpkg { };
 
   ekiga = newScope pkgs.gnome2 ../applications/networking/instant-messengers/ekiga { };
+  
+  hangups = callPackage ../applications/networking/instant-messengers/hangups { };
 
   emulationstation = callPackage ../misc/emulators/emulationstation {
     stdenv = overrideCC stdenv gcc5;
