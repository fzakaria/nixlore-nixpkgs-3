From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/network-interfaces: laziness fix
Date: Wed, 19 Jun 2019 22:37:21 +0000
Message-ID: <63541.patch.4758fbfe7d9a@nixpkgs.nixlore.dev>
In-Reply-To: <63541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541/commits/4758fbfe7d9aaa477191e4a2a9c1a6c5bd6c43c6
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently something else I'm working on made it a problem for config
declarations in this module to depend on evaluating utils.nix. I don't
understand where the evaluation cycle is, but in this case it's shorter
to reference `utils.` explicitly once than it is to say `with utils;`,
so I'm not bothering to think about it very hard.
---
 nixos/modules/tasks/network-interfaces.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index c75d7cbc408b..2149fdbe02d0 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1,7 +1,6 @@
 { config, options, lib, pkgs, utils, ... }:
 
 with lib;
-with utils;
 
 let
 
@@ -48,7 +47,7 @@ let
 
   # We must escape interfaces due to the systemd interpretation
   subsystemDevice = interface:
-    "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
+    "sys-subsystem-net-devices-${utils.escapeSystemdPath interface}.device";
 
   addrOpts = v:
     assert v == 4 || v == 6;
