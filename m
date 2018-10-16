From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moinmoin: 1.9.9 -> 1.9.10 contains fix for CVE-2017-5934 patch can be removed as it's integrated in 1.9.10: https://github.com/moinwiki/moin-1.9/commit/672e54a1af0d65bd81019f78de2a3671e9c3607b
Date: Tue, 16 Oct 2018 21:21:18 +0000
Message-ID: <48589.patch.651ffd1a7b37@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589/commits/651ffd1a7b3757c42e98bb6d90abbce99ec65e18
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moinmoin/default.nix  | 11 +++--------
 .../python-modules/moinmoin/fix_tests.patch           |  9 +++++----
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/moinmoin/default.nix b/pkgs/development/python-modules/moinmoin/default.nix
index db0a5bcca2b3..14bf09f813d3 100644
--- a/pkgs/development/python-modules/moinmoin/default.nix
+++ b/pkgs/development/python-modules/moinmoin/default.nix
@@ -4,22 +4,17 @@
 
 buildPythonPackage rec {
   pname = "moinmoin";
-  version = "1.9.9";
+  version = "1.9.10";
 
-  # SyntaxError in setup.py
+  # Not yet supported, see http://moinmo.in/Python3
   disabled = isPy3k;
 
   src = fetchurl {
     url = "http://static.moinmo.in/files/moin-${version}.tar.gz";
-    sha256 = "197ga41qghykmir80ik17f9hjpmixslv3zjgj7bj9qvs1dvdg5s3";
+    sha256 = "0g05lnl1s8v61phi3z1g3b6lfj4g98grj9kw8nyjl246x0c489ja";
   };
 
   patches = [
-    # Recommended to install on their download page.
-    (fetchpatch {
-      url = "https://bitbucket.org/thomaswaldmann/moin-1.9/commits/561b7a9c2bd91b61d26cd8a5f39aa36bf5c6159e/raw";
-      sha256 = "1nscnl9nspnrwyf3n95ig0ihzndryinq9kkghliph6h55cncfc65";
-    })
     ./fix_tests.patch
   ];
 
diff --git a/pkgs/development/python-modules/moinmoin/fix_tests.patch b/pkgs/development/python-modules/moinmoin/fix_tests.patch
index e9856eeffca6..20f318b4120b 100644
--- a/pkgs/development/python-modules/moinmoin/fix_tests.patch
+++ b/pkgs/development/python-modules/moinmoin/fix_tests.patch
@@ -1,7 +1,8 @@
-diff -ru3 moin-1.9.9-old/MoinMoin/conftest.py moin-1.9.9-new/MoinMoin/conftest.py
---- moin-1.9.9-old/MoinMoin/conftest.py	2016-10-31 23:44:02.000000000 +0300
-+++ moin-1.9.9-new/MoinMoin/conftest.py	2018-02-18 12:13:19.551929093 +0300
-@@ -22,10 +22,11 @@
+diff --git a/MoinMoin/conftest.py b/MoinMoin/conftest.py
+index 8a84ad39..649d13d7 100644
+--- a/MoinMoin/conftest.py
++++ b/MoinMoin/conftest.py
+@@ -22,10 +22,11 @@ use a Config class to define the required configuration within the test class.
  
  import atexit
  import sys
