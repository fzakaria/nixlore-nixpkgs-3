From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.psycopg2: 2.5.4 -> 2.6.1
Date: Tue, 16 Feb 2016 14:50:38 +0000
Message-ID: <13034.patch.ac6a5738697b@nixpkgs.nixlore.dev>
In-Reply-To: <13034@nixpkgs.nixlore.dev>
References: <13034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13034/commits/ac6a5738697ba9daf3127580510cc57582166f93
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit tests are disabled because they require a local instance
of PostgreSQL.

All unit tests pass in my local instance for
  - Python 2.7
  - Python 3.4

One test fails for Python 3.5 (not officialy supported anyway):
  - test_copy_from_propagate_error (psycopg2.tests.test_copy.CopyTests)
    ZeroDivisionError: division by zero

This issue is reported upstream:
https://github.com/psycopg/psycopg2/issues/412
---
 pkgs/top-level/python-packages.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1422ae09cc85..04312bb9b988 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15287,15 +15287,21 @@ in modules // {
   });
 
   psycopg2 = buildPythonPackage rec {
-    name = "psycopg2-2.5.4";
+    name = "psycopg2-2.6.1";
     disabled = isPyPy;
 
-    # error: invalid command 'test'
+    # The unit tests is disabled because they require a local instance of PostgreSQL.
+    # Python 3.5 is not officially supported (https://github.com/psycopg/psycopg2/issues/412)
+    # but only one test fails.
     doCheck = false;
 
+    checkPhase = ''
+      make check PYTHON=${python.executable}
+    '';
+
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/psycopg2/${name}.tar.gz";
-      sha256 = "07ivzl7bq8bjcq5n90w4bsl29gjfm5l8yamw0paxh25si8r3zfi4";
+      sha256 = "0k4hshvrwsh8yagydyxgmd0pjm29lwdxkngcq9fzfzkmpsxrmkva";
     };
 
     buildInputs = optional stdenv.isDarwin pkgs.openssl;
@@ -15307,7 +15313,6 @@ in modules // {
     };
   };
 
-
   publicsuffix = buildPythonPackage rec {
     name = "publicsuffix-${version}";
     version = "1.0.2";
