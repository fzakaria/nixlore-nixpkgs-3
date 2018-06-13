From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/morty: fix non-deterministic failure
Date: Wed, 13 Jun 2018 10:18:17 +0000
Message-ID: <41917.patch.f1711e763eca@nixpkgs.nixlore.dev>
In-Reply-To: <41917@nixpkgs.nixlore.dev>
References: <41917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41917/commits/f1711e763eca2444e48b34d0ec5bd921c945df44
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... due to improper timing
---
 nixos/tests/morty.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/morty.nix b/nixos/tests/morty.nix
index e052ee988060..0a5324259ada 100644
--- a/nixos/tests/morty.nix
+++ b/nixos/tests/morty.nix
@@ -22,9 +22,9 @@ import ./make-test.nix ({ pkgs, ... }:
   testScript =
     { nodes , ... }:
     ''
-      startAll;
+      $mortyProxyWithKey->waitForUnit("default.target");
 
-      $mortyProxyWithKey->waitForUnit("morty");
+      $mortyProxyWithKey->waitForOpenPort(3001);
       $mortyProxyWithKey->succeed("curl -L 127.0.0.1:3001 | grep MortyProxy");
 
     '';
