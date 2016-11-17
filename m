From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.fuzzywuzzy: init at 0.14.0
Date: Thu, 17 Nov 2016 14:00:50 +0000
Message-ID: <20498.patch.8493ba02cdfc@nixpkgs.nixlore.dev>
In-Reply-To: <20498@nixpkgs.nixlore.dev>
References: <20498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20498/commits/8493ba02cdfcd68d319e30125b34a79d2e4d89f8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/pypi-hashes/hashes.json     | 13 +++++++++++++
 .../interpreters/python/pypi-hashes/packages.txt    |  1 +
 pkgs/top-level/python-packages.nix                  |  7 +++++++
 3 files changed, 21 insertions(+)

diff --git a/pkgs/development/interpreters/python/pypi-hashes/hashes.json b/pkgs/development/interpreters/python/pypi-hashes/hashes.json
index 152637528db8..fdbaa687ae49 100644
--- a/pkgs/development/interpreters/python/pypi-hashes/hashes.json
+++ b/pkgs/development/interpreters/python/pypi-hashes/hashes.json
@@ -83,6 +83,19 @@
       }
     }
   },
+  "fuzzywuzzy": {
+    "latest_version": "0.14.0",
+    "meta": {
+      "description": "Fuzzy string matching in python",
+      "homepage": "https://github.com/seatgeek/fuzzywuzzy"
+    },
+    "versions": {
+      "0.14.0": {
+        "sha256": "8f2308ae51556a5195e19f2bd7f3d72daebd23d0d53fa6bcbaf4d31c2a39a5b9",
+        "url": "https://files.pythonhosted.org/packages/04/4d/1c9ae2b56fa1ad9a69999b9f82b05e44d3af97d042a5f8950745a44cd8f1/fuzzywuzzy-0.14.0.tar.gz"
+      }
+    }
+  },
   "toolz": {
     "latest_version": "0.8.0",
     "meta": {
diff --git a/pkgs/development/interpreters/python/pypi-hashes/packages.txt b/pkgs/development/interpreters/python/pypi-hashes/packages.txt
index 2963654f2474..973ac21f4b8b 100644
--- a/pkgs/development/interpreters/python/pypi-hashes/packages.txt
+++ b/pkgs/development/interpreters/python/pypi-hashes/packages.txt
@@ -4,4 +4,5 @@ Cython
 cytoolz
 dask
 DataShape
+fuzzywuzzy
 toolz
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfc29a20cb68..cc9cc42ac0eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11652,6 +11652,13 @@ in {
     };
   };
 
+  fuzzywuzzy = buildPyPIPackage rec {
+    pname = "fuzzywuzzy";
+    buildInputs = with self; [ pycodestyle ];
+    propagatedBuildInputs = with self; [ python-Levenshtein ];
+    meta.maintainer = maintainers.fridh;
+  };
+
   gcovr = buildPythonPackage rec {
     name = "gcovr-2.4";
 
