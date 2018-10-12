From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.version: change from "pre-" to "post-"
Date: Fri, 12 Oct 2018 18:36:28 +0000
Message-ID: <48279.patch.f1097e576230@nixpkgs.nixlore.dev>
In-Reply-To: <48279@nixpkgs.nixlore.dev>
References: <48279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48279/commits/f1097e576230b21f800ec522daaa2ba51d690a0a
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the release is out, I think the nixpkgs tree should identify
itself as 18.09post-git instad of 18.09pre-git.

This fixes snippets like this when building from git:

 lib.versionOlder lib.version "18.09"

Before:

  nix-repl> lib.versionOlder "18.09pre-git" "18.09"
  true

After:

  nix-repl> lib.versionOlder "18.09post-git" "18.09"
  false

(It also fixes the opposite test, lib.versionAtLeast.)
---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 8da2b0c1fbe8..9c7aa26e3e7c 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -103,7 +103,7 @@ rec {
     let suffixFile = ../.version-suffix;
     in if pathExists suffixFile
     then lib.strings.fileContents suffixFile
-    else "pre-git";
+    else "post-git";
 
   # Attempt to get the revision nixpkgs is from
   revisionWithDefault = default:
