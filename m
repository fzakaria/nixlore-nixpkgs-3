From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove servalcatty
Date: Mon, 14 Dec 2026 22:30:47 +0000
Message-ID: <602520.patch.02b8505bc891@nixpkgs.nixlore.dev>
In-Reply-To: <602520@nixpkgs.nixlore.dev>
References: <602520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602520/commits/02b8505bc89190fc00181151a68f4de14f3bfd25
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
index fe6196911654..8c6914522cd9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25211,13 +25211,6 @@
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
index 85cb335f6836..ac711c6acf94 100644
--- a/pkgs/by-name/v2/v2ray/package.nix
+++ b/pkgs/by-name/v2/v2ray/package.nix
@@ -71,7 +71,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "v2ray";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [
-      servalcatty
       ryan4yin
     ];
   };
