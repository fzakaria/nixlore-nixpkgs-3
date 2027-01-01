From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: only copy the included Nixpkgs release notes
Date: Fri, 01 Jan 2027 16:28:08 +0000
Message-ID: <610211.patch.9d30ce31dc61@nixpkgs.nixlore.dev>
In-Reply-To: <610211@nixpkgs.nixlore.dev>
References: <610211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610211/commits/9d30ce31dc61098815ce3597e381b167aaa426e0
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual only includes rl-2505.section.md, but copying the whole
directory made every Nixpkgs release note edit rebuild the manual and
everything that depends on it.
---
 nixos/doc/manual/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 7ae644853123..bb8818b9bdb9 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -112,7 +112,8 @@ let
   prepareManualFromMD = ''
     cp -r --no-preserve=all $inputs/* .
 
-    cp -r ${../../../doc/release-notes} ./release-notes-nixpkgs
+    mkdir release-notes-nixpkgs
+    cp ${../../../doc/release-notes/rl-2505.section.md} ./release-notes-nixpkgs/rl-2505.section.md
 
     cp --no-preserve=all ${./nav.json} nav.json
 
