From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: run shell tests
Date: Thu, 30 Jan 2020 16:17:29 +0000
Message-ID: <78876.patch.bec66839d71d@nixpkgs.nixlore.dev>
In-Reply-To: <78876@nixpkgs.nixlore.dev>
References: <78876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78876/commits/bec66839d71d59795b1f1fe57513f7ec475d3e92
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/subunit/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index 03d0b27722ba..21e258bd0b8e 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -26,9 +26,14 @@ buildPythonPackage {
   checkPhase = ''
     # Not very necessary. This test isn't actually currently run
     substituteInPlace python/iso8601/test_iso8601.py --replace "import iso8601" "import subunit.iso8601 as iso8601"
+    export SHELL_SHARE=./shell/share/
+    patchShebangs ./shell/tests/*.sh
+    # this SHOULD run all tests in python/subunit/tests, but only runs ./shell/tests/*
+    ${python.interpreter} -m unittest all_tests.py
 
-    ${python.interpreter} -m unittest all_tests.py # theoretically this should run all tests, but doesn't work. /bin/sh can't source paths
-    pytest --pyargs subunit.tests # This has ~30 fails, most down to some classes missing "option" attribute.
+    # Use pyargs b/c tests are in site-packages/subunit/tests/...
+    # This has ~30 fails, most down to some classes missing "option" attribute. Don't know cause of others
+    pytest --pyargs subunit.tests
   '';
 
   meta = pkgs.subunit.meta;
