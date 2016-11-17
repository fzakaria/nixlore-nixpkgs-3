From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildpypipackage: relative paths
Date: Thu, 17 Nov 2016 14:00:51 +0000
Message-ID: <20498.patch.7eaf6353d500@nixpkgs.nixlore.dev>
In-Reply-To: <20498@nixpkgs.nixlore.dev>
References: <20498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20498/commits/7eaf6353d5002374773051e46c62f95d5d928724
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/pypi-hashes/update_hashes          | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/pypi-hashes/update_hashes b/pkgs/development/interpreters/python/pypi-hashes/update_hashes
index cb6a3805caf4..2477c37d75a3 100755
--- a/pkgs/development/interpreters/python/pypi-hashes/update_hashes
+++ b/pkgs/development/interpreters/python/pypi-hashes/update_hashes
@@ -9,12 +9,15 @@ from iso8601 import parse_date
 from pkg_resources import parse_version
 import subprocess
 import fuzzywuzzy.fuzz as fz
+import os
+
+DIR = os.path.dirname(__file__)
 
 INDEX = "https://pypi.io/pypi"
 """url of PyPI"""
 
-FILENAME_PACKAGES = "packages.txt"
-FILENAME_HASHES = "hashes.json"
+FILENAME_PACKAGES = os.path.join(DIR, "packages.txt")
+FILENAME_HASHES = os.path.join(DIR, "hashes.json")
 
 NSEMAPHORE = 200
 """Maximum amount of concurrent requests"""
