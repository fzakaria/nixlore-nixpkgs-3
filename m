From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pathpy: skip performance test
Date: Wed, 19 Dec 2018 22:37:17 +0000
Message-ID: <52548.patch.bc869bdcef2f@nixpkgs.nixlore.dev>
In-Reply-To: <52548@nixpkgs.nixlore.dev>
References: <52548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52548/commits/bc869bdcef2f9be3c52281d4ed295388897b699a
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test may fail non-deterministically, as it does right now on hydra.
---
 pkgs/development/python-modules/path.py/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/path.py/default.nix b/pkgs/development/python-modules/path.py/default.nix
index f9f748581499..fc20624e3fa7 100644
--- a/pkgs/development/python-modules/path.py/default.nix
+++ b/pkgs/development/python-modules/path.py/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
   checkPhase = ''
     # Ignore pytest configuration
     rm pytest.ini
-    py.test test_path.py
+    # ignore performance test which may fail when the system is under load
+    py.test -v -k 'not TestPerformance' test_path.py
   '';
 }
