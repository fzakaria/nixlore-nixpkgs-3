From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/top-level: attrs -> lazyAttrsOf for system.build
Date: Sat, 15 Feb 2020 03:59:12 +0000
Message-ID: <80162.patch.56ff61fd1586@nixpkgs.nixlore.dev>
In-Reply-To: <80162@nixpkgs.nixlore.dev>
References: <80162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80162/commits/56ff61fd158646e4dcbf6fd6c8f49284a19870c3
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/62856
---
 nixos/modules/system/activation/top-level.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index f67d29005616..df9e22756a21 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -147,7 +147,7 @@ in
     system.build = mkOption {
       internal = true;
       default = {};
-      type = types.attrs;
+      type = with types; lazyAttrsOf unspecified;
       description = ''
         Attribute set of derivations used to setup the system.
       '';
