From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] forgejo-runner: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:56:29 +0000
Message-ID: <606561.patch.de7da10394c7@nixpkgs.nixlore.dev>
In-Reply-To: <606561@nixpkgs.nixlore.dev>
References: <606561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606561/commits/de7da10394c741080a2b37442d1fa862992aa8ed
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-runner/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 8df248b71303..9af5a85ea6bc 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
   ];
 
   checkFlags = [
-    "-skip ${lib.concatStringsSep "|" disabledTests}"
+    "-skip=${lib.concatStringsSep "|" disabledTests}"
   ];
 
   # Upstream offers '-args -features "-"' as go test flag to skip tests that require either lxc or docker.
@@ -102,6 +102,8 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Runner for Forgejo based on act";
     homepage = "https://code.forgejo.org/forgejo/runner";
