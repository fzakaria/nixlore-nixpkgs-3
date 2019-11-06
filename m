From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bitcoind: remove PermissionsStartOnly
Date: Wed, 06 Nov 2019 10:51:50 +0000
Message-ID: <72881.patch.e60260f51a24@nixpkgs.nixlore.dev>
In-Reply-To: <72881@nixpkgs.nixlore.dev>
References: <72881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72881/commits/e60260f51a24d5f35c82c988cc9ecc5ceacfd72b
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unneded because there are no extra commands like ExecStartPre
---
 nixos/modules/services/networking/bitcoind.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
index 1439d739da9d..2b1d45ba7f43 100644
--- a/nixos/modules/services/networking/bitcoind.nix
+++ b/nixos/modules/services/networking/bitcoind.nix
@@ -177,9 +177,6 @@ in {
         NoNewPrivileges = "true";
         PrivateDevices = "true";
         MemoryDenyWriteExecute = "true";
-
-        # Permission for preStart
-        PermissionsStartOnly = "true";
       };
     };
     users.users.${cfg.user} = {
