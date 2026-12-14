From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove servalcatty
Date: Mon, 14 Dec 2026 22:31:05 +0000
Message-ID: <602521.patch.89ddb959e52d@nixpkgs.nixlore.dev>
In-Reply-To: <602521@nixpkgs.nixlore.dev>
References: <602521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602521/commits/89ddb959e52d09fe081e4ad31922248d011329f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive and not an org member.

(cherry picked from commit 5e6e240fd010a49c2d7f805f4d0350fa7e518b9c)
---
 maintainers/maintainer-list.nix   | 7 -------
 nixos/tests/v2ray.nix             | 4 ++--
 pkgs/by-name/v2/v2ray/package.nix | 1 -
 3 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0f1745c38799..f4b26662f55a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27212,13 +27212,6 @@
     githubId = 56278796;
     name = "Sergio Ribera";
   };
-  servalcatty = {
-    email = "servalcat@pm.me";
-    github = "servalcatty";
-    githubId = 51969817;
-    name = "Serval";
-    keys = [ { fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C"; } ];
-  };
   sestrella = {
     email = "sestrella.me@gmail.com";
     github = "sestrella";
diff --git a/nixos/tests/v2ray.nix b/nixos/tests/v2ray.nix
index 29b7c8635444..b47dc32d505a 100644
--- a/nixos/tests/v2ray.nix
+++ b/nixos/tests/v2ray.nix
@@ -66,8 +66,8 @@ let
 in
 {
   name = "v2ray";
-  meta = with lib.maintainers; {
-    maintainers = [ servalcatty ];
+  meta = {
+    maintainers = [ ];
   };
   nodes.machine =
     { pkgs, ... }:
diff --git a/pkgs/by-name/v2/v2ray/package.nix b/pkgs/by-name/v2/v2ray/package.nix
index 9cbe1781c438..27d3d399b799 100644
--- a/pkgs/by-name/v2/v2ray/package.nix
+++ b/pkgs/by-name/v2/v2ray/package.nix
@@ -71,7 +71,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "v2ray";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      servalcatty
       ryan4yin
     ];
   };
