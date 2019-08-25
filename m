From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/memcached: Remove PrivateUsers
Date: Sun, 25 Aug 2019 14:35:13 +0000
Message-ID: <67444.patch.cabab90ad264@nixpkgs.nixlore.dev>
In-Reply-To: <67444@nixpkgs.nixlore.dev>
References: <67444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67444/commits/cabab90ad2640544476cb9e89c61e7343892ac65
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break systems using the hardened profile.
Ref #62936
cc @Izorkin
---
 nixos/modules/services/databases/memcached.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/databases/memcached.nix b/nixos/modules/services/databases/memcached.nix
index f9e403dfc0c2..84d2c8674f4e 100644
--- a/nixos/modules/services/databases/memcached.nix
+++ b/nixos/modules/services/databases/memcached.nix
@@ -103,7 +103,6 @@ in
         LockPersonality = true;
         RestrictRealtime = true;
         PrivateMounts = true;
-        PrivateUsers = true;
         MemoryDenyWriteExecute = true;
       };
     };
