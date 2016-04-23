From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] pythonPackages.backports_shutil_get_terminal_size: init at 1.0.0
Date: Sat, 23 Apr 2016 14:51:30 +0000
Message-ID: <14927.patch.5b2749942858@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927/commits/5b2749942858afc325126a665c235a8a16adb5c3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypi-packages.txt |  1 +
 pkgs/development/python-modules/pypi-sources.json | 14 ++++++++++++++
 pkgs/top-level/python-packages.nix                |  9 +++++++++
 3 files changed, 24 insertions(+)

diff --git a/pkgs/development/python-modules/pypi-packages.txt b/pkgs/development/python-modules/pypi-packages.txt
index c3860692f0f6..ce2ac2a52595 100644
--- a/pkgs/development/python-modules/pypi-packages.txt
+++ b/pkgs/development/python-modules/pypi-packages.txt
@@ -1,6 +1,7 @@
 aiohttp
 alabaster
 argparse
+backports.shutil_get_terminal_size
 bokeh
 blaze
 cffi
diff --git a/pkgs/development/python-modules/pypi-sources.json b/pkgs/development/python-modules/pypi-sources.json
index 8edba9842b70..42073b16bfaa 100644
--- a/pkgs/development/python-modules/pypi-sources.json
+++ b/pkgs/development/python-modules/pypi-sources.json
@@ -1931,6 +1931,20 @@
       }
     }
   },
+  "backports.shutil_get_terminal_size": {
+    "latest_version": "1.0.0",
+    "meta": {
+      "description": "A backport of the get_terminal_size function from Python 3.3's shutil",
+      "homepage": "https://github.com/chrippa/backports.shutil_get_terminal_size",
+      "license": "MIT"
+    },
+    "versions": {
+      "1.0.0": {
+        "sha256": "713e7a8228ae80341c70586d1cc0a8caa5207346927e23d09dcbcaf18eadec80",
+        "url": "https://pypi.io/packages/ec/9c/368086faa9c016efce5da3e0e13ba392c9db79e3ab740b763fe28620b18b/backports.shutil_get_terminal_size-1.0.0.tar.gz"
+      }
+    }
+  },
   "blaze": {
     "latest_version": "0.9.1",
     "meta": {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2658e1b969e..7475e5095bac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1489,6 +1489,15 @@ in modules // {
     };
   };
 
+  backports_shutil_get_terminal_size = buildPythonPackage {
+    name = "backports.shutil_get_terminal_size";
+
+    buildInputs = with self; [ pytest ];
+    checkPhase = ''
+      py.test
+    '';
+  };
+
   backports_ssl_match_hostname_3_4_0_2 = self.buildPythonPackage rec {
     name = "backports.ssl_match_hostname-3.4.0.2";
 
