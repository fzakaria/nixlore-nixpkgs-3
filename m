From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] bulwark: 1.22.2 -> 1.23.0
Date: Fri, 16 Oct 2026 17:47:26 +0000
Message-ID: <574920.patch.b0dcfe5862c9@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/b0dcfe5862c9f740986dc947504383ff00f96ee4
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
index aaa9a0193de2..d36855485a77 100644
--- a/pkgs/by-name/bu/bulwark/package.nix
+++ b/pkgs/by-name/bu/bulwark/package.nix
@@ -10,13 +10,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bulwark";
-  version = "1.22.2";
+  version = "1.23.0";
 
   src = fetchFromGitHub {
     owner = "bulwarkmail";
     repo = "webmail";
     tag = finalAttrs.version;
-    hash = "sha256-Ap2i0TpFew7vBBY4GeHuG1b5oCsHAol60JZMCPH+jno=";
+    hash = "sha256-xYlduKAQCMTosWBXDFX0Q+HzvDvEEASTnmuOy6hhKJY=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  npmDepsHash = "sha256-OEHTXSzaydDlZ0A6BzIa7wg9QS6QsI59+3e3gsF91QM=";
+  npmDepsHash = "sha256-GsA6N+JI9t4vK7x+RYEGtHB0raLNdXfSVNyJ6PrxO1I=";
 
   strictDeps = true;
 
