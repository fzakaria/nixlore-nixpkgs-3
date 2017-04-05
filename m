From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Skip filesystem check for bindfs
Date: Wed, 05 Apr 2017 18:59:37 +0000
Message-ID: <24657.patch.d431dd9fb54b@nixpkgs.nixlore.dev>
In-Reply-To: <24657@nixpkgs.nixlore.dev>
References: <24657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24657/commits/d431dd9fb54b1976e33626c3c9ea225a6afeb99e
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bindfs (FUSE) provides a pseudo-filesystem and as such does not benefit from a file system check.
---
 nixos/modules/tasks/filesystems.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 3951d617f6f1..c857153dc509 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -4,7 +4,6 @@ with lib;
 with utils;
 
 let
-
   addCheckDesc = desc: elemType: check: types.addCheck elemType check
     // { description = "${elemType.description} (with check: ${desc})"; };
   nonEmptyStr = addCheckDesc "non-empty" types.str
