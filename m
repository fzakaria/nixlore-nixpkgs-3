From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hangups: init at 0.4.4
Date: Sat, 31 Mar 2018 19:52:30 +0000
Message-ID: <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
In-Reply-To: <38255@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255/commits/53811622a7a5a866bfe9755647f713a978d60ad6
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added explicit check phase
---
 .../instant-messengers/hangups/default.nix    | 70 +++++++++++++++++++
 .../python-modules/ReParser/default.nix       |  2 -
 .../python-modules/readlike/default.nix       |  1 -
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 72 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/hangups/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
new file mode 100644
index 000000000000..6c552207df25
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/hangups/default.nix
@@ -0,0 +1,70 @@
+{ stdenv, python3 }:
+let 
+  packageOverrides = self: super:{
+
+    ConfigArgParse = super.ConfigArgParse.overridePythonAttrs (oldAttrs: rec {
+      version = "0.11.0";
+      src = oldAttrs.src.override {
+        inherit version; 
+        sha256 = "12dcl0wdsjxgphxadyz9bdzbvlwfaqgvba9s59ghajw4yqiyi2kc";
+      };
+    });
+
+    aiohttp = super.aiohttp.overridePythonAttrs (oldAttrs: rec {
+      version = "2.3.10";
+      src = oldAttrs.src.override {
+        inherit version;
+        sha256 = "0r0955ar0yiwbp3war35z8zncs01nq84wdwk0v3s8f547dcadpca";
+      };
+    }); 
+
+    MechanicalSoup = super.MechanicalSoup.overridePythonAttrs (oldAttrs: rec {
+      version = "0.6.0";
+      src = oldAttrs.src.override {
+        inherit version;
+        extension = "zip";
+        sha256 = "0ka3nximli7wcpy381grn6d75fnpf91050iwdcj4shf53z0m1fg2";
+      };
+    }); 
+  };
+  pythonPackages = (python3.override { inherit packageOverrides; }).pkgs;
+
+in pythonPackages.buildPythonApplication rec {
+  pname = "hangups";
+  version = "0.4.4";
+  disabled = !pythonPackages.isPy3k;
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
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "1sm8c9mfcdyhlb6k2cq1r4j3zpc4z47z7zs8yycmf45nmv0vg0h9";
+  };
+
+  checkInputs = [ 
+    pythonPackages.docutils
+    pythonPackages.pytest
+  ];
+  
+  checkPhase = ''
+    python3 setup.py check --metadata --restructuredtext --strict
+  '';
+
+  doCheck = true;
+ 
+  meta = with stdenv.lib; {
+    description = "The first third-party instant messaging client for Google Hangouts";
+    homepage = http://github.com/tdryer/hangups;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/ReParser/default.nix b/pkgs/development/python-modules/ReParser/default.nix
index 270e1fe9de87..cdd6c18991ad 100644
--- a/pkgs/development/python-modules/ReParser/default.nix
+++ b/pkgs/development/python-modules/ReParser/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
     sha256 = "0nniqb69xr0fv7ydlmrr877wyyjb61nlayka7xr08vlxl9caz776";
   };
 
-  name = "${pname}-${version}";
-
   meta = {
     homepage = https://github.com/xmikos/reparser;
     description = "Simple regex-based lexer/parser for inline markup";
diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
index 295cc8c04696..869c7374a67a 100644
--- a/pkgs/development/python-modules/readlike/default.nix
+++ b/pkgs/development/python-modules/readlike/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "1ck65ycw51f4xnbh4sg9axgbl81q3azpzvd5f2nvrv2fla9m8r08";
   };
-  name = "${pname}-${version}";
  
   meta = {
     homepage = http://jangler.info/code/readlike;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2704910be948..9646f66b6b02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2801,6 +2801,8 @@ with pkgs;
 
   hardinfo = callPackage ../tools/system/hardinfo { };
 
+  hangups = callPackage ../applications/networking/instant-messengers/hangups { };
+
   hdapsd = callPackage ../os-specific/linux/hdapsd { };
 
   hddtemp = callPackage ../tools/misc/hddtemp { };
