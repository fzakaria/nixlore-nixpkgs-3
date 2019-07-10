From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/users-groups: refactor generating subuid/subgid
Date: Wed, 10 Jul 2019 17:48:31 +0000
Message-ID: <64594.patch.ced52d908e82@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/ced52d908e826de8b521a2b64aea25573e6b0f5e
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factor the "lines of colon-separated fields" format out to a function,
so the subuid and subgid formatting can work at a more abstract level of
lists of lists of fields.

I find this easier to read and reason about, and it's also reusable for
other files in /etc.
---
 nixos/modules/config/users-groups.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c3f228c9bcc4..7c72bffff6f6 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -354,17 +354,8 @@ let
     };
   };
 
-  mkSubuidEntry = user: concatStrings (
-    map (range: "${user.name}:${toString range.startUid}:${toString range.count}\n")
-      user.subUidRanges);
-
-  subuidFile = concatStrings (map mkSubuidEntry (attrValues cfg.users));
-
-  mkSubgidEntry = user: concatStrings (
-    map (range: "${user.name}:${toString range.startGid}:${toString range.count}\n")
-        user.subGidRanges);
-
-  subgidFile = concatStrings (map mkSubgidEntry (attrValues cfg.users));
+  # format a list of lists into the colon-separated lines of /etc/passwd and similar
+  mkDatabase = concatMapStrings (entry: concatMapStringsSep ":" toString entry + "\n");
 
   idsAreUnique = set: idAttr: !(fold (name: args@{ dup, acc }:
     let
@@ -546,14 +537,21 @@ in {
     environment.systemPackages = systemShells;
 
     environment.etc = {
+
       "subuid" = {
-        text = subuidFile;
+        text = mkDatabase (concatMap (
+          user: map (range: [user.name range.startUid range.count]) user.subUidRanges
+        ) (attrValues cfg.users));
         mode = "0644";
       };
+
       "subgid" = {
-        text = subgidFile;
+        text = mkDatabase (concatMap (
+          user: map (range: [user.name range.startGid range.count]) user.subGidRanges
+        ) (attrValues cfg.users));
         mode = "0644";
       };
+
     } // (mapAttrs' (name: { packages, ... }: {
       name = "profiles/per-user/${name}";
       value.source = pkgs.buildEnv {
