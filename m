From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] mercurial: 7.2.4 -> 7.2.6
Date: Thu, 24 Dec 2026 09:41:08 +0000
Message-ID: <606832.patch.73ea0128c414@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/73ea0128c41487160cb447f373027e2655f70048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094108.nNrqXYPcP90PM3aBGEAQMTgZp9jziHfHJ1RHveU7Ae4@z>

7.2.6 is a critical security release fixing HG-SA-2026-001 to 004
(arbitrary code execution via archive, cache poisoning integrity
bypass, write through symlink during parallel update, config injection
through malformed .hgsub). 7.2.5 also updated the vendored and Rust
zstd for CVE-2026-124851 and other Rust dependencies with RUSTSEC
advisories.

Changelog: https://mercurial-scm.org/relnotes/7.2
(cherry picked from commit 4927cf152edac1866a3fad7b0c44975e6873eb38)
---
 pkgs/by-name/me/mercurial/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 9b57fc411e86..f2dbb83fe4b7 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -43,11 +43,11 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mercurial${lib.optionalString fullBuild "-full"}";
-  version = "7.2.4";
+  version = "7.2.6";
 
   src = fetchurl {
     url = "https://mercurial-scm.org/release/mercurial-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hYOeDznmy4k6iJMqo272YXWfPFxd5FUa0mvZ31PLcaI=";
+    hash = "sha256-klyuDdoal0Bu+ZnlPJKh0Y7zda3ULi01QVv0gRWjF5k=";
   };
 
   pyproject = false;
@@ -57,7 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       rustPlatform.fetchCargoVendor {
         inherit (finalAttrs) src;
         name = "mercurial-${finalAttrs.version}";
-        hash = "sha256-OGsHK3Bh47V4n+7HYpVp/jymCz1QY45rkWlAW0Hob7g=";
+        hash = "sha256-DOorUsdqr8vO2z5oucgiygpeeS1pxlir5cH6lqw0PHw=";
         sourceRoot = "mercurial-${finalAttrs.version}/rust";
       }
     else
