From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python314: 3.14.10 -> 3.14.11
Date: Thu, 24 Dec 2026 09:41:46 +0000
Message-ID: <606832.patch.f202ae98020f@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/f202ae98020fceab8fdb361024d2bda7c8051d44
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094146.BuFV7Sj_l4-pt4UJy32pxqUbpvjGqCCu0z-m8t2Qick@z>

https://docs.python.org/release/3.14.11/whatsnew/changelog.html

Fixes:
CVE-2026-107784, CVE-2026-113351, CVE-2026-115506, CVE-2026-115559,
CVE-2026-115791, CVE-2026-116566, CVE-2026-117610, CVE-2026-118370,
CVE-2026-119170, CVE-2026-124249, CVE-2026-124317, CVE-2026-124851,
CVE-2026-128241, CVE-2026-134703, CVE-2026-16052

(cherry picked from commit d6382c476c3dc20ef0578f2da164202c507b263a)
---
 pkgs/development/interpreters/python/cpython/default.nix | 2 +-
 pkgs/development/interpreters/python/default.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index c710d1edea1b..b7c8d719b209 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -396,7 +396,7 @@ stdenv.mkDerivation (finalAttrs: {
     # errors.
     ./virtualenv-permissions.patch
   ]
-  ++ optionals (pythonAtLeast "3.13" && pythonOlder "3.15") [
+  ++ optionals (pythonAtLeast "3.13" && pythonOlder "3.14") [
     ./3.13/virtualenv-permissions.patch
   ]
   ++ optionals (mimetypesSupport && pythonAtLeast "3.16") [
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 34899c3ad595..6653938d2bee 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -20,10 +20,10 @@
         sourceVersion = {
           major = "3";
           minor = "14";
-          patch = "10";
+          patch = "11";
           suffix = "";
         };
-        hash = "sha256-3kFKVxGavvUnhNiZPjQdU67WNfwrBcJgfZ+YosW3IDI=";
+        hash = "sha256-cAtlRMOdq1jc3i2TWOd6NAiZWqG/n6brURBUMv5OYzU=";
       };
     };
 
