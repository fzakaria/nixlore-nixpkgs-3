From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rename mutableUsers to onlyDeclarative,
Date: Sat, 23 Jul 2016 16:55:08 +0000
Message-ID: <17210.patch.584f383efb74@nixpkgs.nixlore.dev>
In-Reply-To: <17210@nixpkgs.nixlore.dev>
References: <17210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17210/commits/584f383efb74342619551fc2a5c5254c20f43d78
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and reverse the relevant trues and falses
---
 nixos/modules/programs/shadow.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 2ff4462e6c64..664962a2e0f5 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -60,7 +60,7 @@ in
   config = {
 
     environment.systemPackages =
-      lib.optional config.users.onlyDeclarative pkgs.shadow ++
+      lib.optional (!config.users.onlyDeclarative) pkgs.shadow ++
       lib.optional (types.shellPackage.check config.users.defaultUserShell)
         config.users.defaultUserShell;
 
@@ -103,7 +103,7 @@ in
       };
 
     security.setuidPrograms = [ "su" "chfn" ]
-      ++ lib.optionals config.users.onlyDeclarative
+      ++ lib.optionals (!config.users.onlyDeclarative)
       [ "passwd" "sg" "newgrp"
         "newuidmap" "newgidmap" # new in shadow 4.2.x
       ];
