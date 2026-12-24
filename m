From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python315: 3.15.2 -> 3.15.3
Date: Thu, 24 Dec 2026 09:41:45 +0000
Message-ID: <606832.patch.8038e5804e1d@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/8038e5804e1d8faf59e279b821bb7a05cb06d239
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094145.nLHWjjM1MHrIZb0sN_nwjDJaZICbiMr2yWXvEhdSWZk@z>

https://docs.python.org/release/3.15.3/whatsnew/changelog.html

Fixes:
CVE-2026-107784, CVE-2026-113351, CVE-2026-115506, CVE-2026-115559,
CVE-2026-115791, CVE-2026-116566, CVE-2026-117610, CVE-2026-118370,
CVE-2026-124249, CVE-2026-124317, CVE-2026-124851, CVE-2026-128241,
CVE-2026-134703, CVE-2026-16052

(cherry picked from commit 05c4409a16a31c807ff32e3c17b09a724ffc7c7f)
---
 pkgs/development/interpreters/python/cpython/default.nix | 2 +-
 pkgs/development/interpreters/python/default.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 5ed4be532cd6..c710d1edea1b 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -396,7 +396,7 @@ stdenv.mkDerivation (finalAttrs: {
     # errors.
     ./virtualenv-permissions.patch
   ]
-  ++ optionals (pythonAtLeast "3.13") [
+  ++ optionals (pythonAtLeast "3.13" && pythonOlder "3.15") [
     ./3.13/virtualenv-permissions.patch
   ]
   ++ optionals (mimetypesSupport && pythonAtLeast "3.16") [
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 8ddce68bd172..34899c3ad595 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -79,10 +79,10 @@
       sourceVersion = {
         major = "3";
         minor = "15";
-        patch = "2";
+        patch = "3";
         suffix = "";
       };
-      hash = "sha256-i1U20oAULs9s3+FdEqIbocZeMAu/eyio0M24SVdXl94=";
+      hash = "sha256-VmYvmqQQ4Ed5d7IdzaX4GITl4Ag8kV5yWdL0zN5Psag=";
       inherit passthruFun;
     };
 
