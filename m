From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nexus: fix for i686
Date: Fri, 18 May 2018 21:32:24 +0000
Message-ID: <40743.patch.1b4af0392f74@nixpkgs.nixlore.dev>
In-Reply-To: <40743@nixpkgs.nixlore.dev>
References: <40743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40743/commits/1b4af0392f7419a2f5a741a6c38ddcec8440c429
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test failed because qemu-system-i386 can only simulate 2047M RAM
(not 2048)
---
 nixos/tests/nexus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nexus.nix b/nixos/tests/nexus.nix
index d12d06c2c00f..be8862018777 100644
--- a/nixos/tests/nexus.nix
+++ b/nixos/tests/nexus.nix
@@ -13,7 +13,7 @@ import ./make-test.nix ({ pkgs, ...} : {
 
     server =
       { config, pkgs, ... }:
-      { virtualisation.memorySize = 2048;
+      { virtualisation.memorySize = 2047; # qemu-system-i386 has a 2047M limit
         virtualisation.diskSize = 2048;
 
         services.nexus.enable = true;
