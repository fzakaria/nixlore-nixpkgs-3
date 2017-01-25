From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] pythonPackages.husl: init -> 4.0.3
Date: Wed, 25 Jan 2017 21:58:10 +0000
Message-ID: <22147.patch.2e43da947761@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147/commits/2e43da947761af030263854faca7b8a049282119
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99196ad94e63..b611397741a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12694,6 +12694,21 @@ in {
     };
   };
 
+  husl = buildPythonPackage rec {
+    pname    = "husl";
+    name    = "${pname}-${version}";
+    version = "4.0.3";
+
+    # ImportError: No module named tests
+    doCheck = false;
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/h/husl/${name}.tar.gz";
+      sha256 = "1fahd35yrpvdqzdd1r6r416d0csg4jbxwlkzm19sa750cljn47ca";
+    };
+
+  };
+
   hvac = buildPythonPackage rec {
     name    = "hvac-${version}";
     version = "0.2.15";
