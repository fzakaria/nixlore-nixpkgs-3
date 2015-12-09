From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] castle_combat: mark as broken
Date: Wed, 09 Dec 2015 09:11:14 +0000
Message-ID: <11572.patch.318fa0732dce@nixpkgs.nixlore.dev>
In-Reply-To: <11572@nixpkgs.nixlore.dev>
References: <11572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11572/commits/318fa0732dce01c4a40879d8b37d2e48cf7213d5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to pygame error.
---
 pkgs/games/castle-combat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/castle-combat/default.nix b/pkgs/games/castle-combat/default.nix
index 789b043e18f2..d4f8f7cec7ae 100644
--- a/pkgs/games/castle-combat/default.nix
+++ b/pkgs/games/castle-combat/default.nix
@@ -49,6 +49,8 @@ export LD_LIBRARY_PATH=\"$(cat ${stdenv.cc}/nix-support/orig-cc)/lib64\:"'${doll
   # No test suite.
   doCheck = false;
 
+  broken = true; # pygame.error: Unrecognized music format
+
   meta = {
     description = "Castle-Combat, a clone of the old arcade game Rampart";
 
