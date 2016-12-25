From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/88] tests/storage: Don't import <nixpkgs>
Date: Sun, 25 Dec 2016 06:09:59 +0000
Message-ID: <21403.patch.d4f6c45f9da9@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/d4f6c45f9da97fa45e26c60947fcd2147a40b2c8
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's use relative paths instead, because the version in <nixpkgs>
isn't necessarily the same as the current nixpkgs tree.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index d5ae666a1274..3f22a8c55336 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -4,7 +4,7 @@ with pkgs.lib;
 
 let
   mkConf = cfg: let
-    config = (import <nixpkgs/nixos/lib/eval-config.nix> {
+    config = (import ../lib/eval-config.nix {
       modules = singleton cfg;
     }).config;
   in pkgs.writeText "storage.xml" (builtins.toXML {
