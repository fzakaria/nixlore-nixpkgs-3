From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: 2.56.1 -> 2.98.0
Date: Mon, 21 Dec 2026 19:30:45 +0000
Message-ID: <605663.patch.e2dfb788bac6@nixpkgs.nixlore.dev>
In-Reply-To: <605663@nixpkgs.nixlore.dev>
References: <605663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605663/commits/e2dfb788bac6626a67918e7a8563b890804641c0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index eac3068789b6..fce7b836aa36 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -66,7 +66,7 @@ assert svnSupport -> perlSupport;
 assert withBreakingChanges -> rustSupport;
 
 let
-  version = "2.56.1";
+  version = "2.98.0";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [
     CGI
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
         }.tar.xz"
       else
         "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-8LC/iSZLm9LhxkA2PnUpZDmJ2nYoFgBHPFB0XNNKYH8=";
+    hash = "sha256-5H2KJ7CTp/HDu33QsRr5qfGHsUtiNJAz9F5+PHrRVyU=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
