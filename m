From: "h0m1" <h0m1@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage-1: create temporary secrets directory in /tmp and not in cwd
Date: Tue, 19 Nov 2019 20:14:48 +0000
Message-ID: <73780.patch.3802c4962e54@nixpkgs.nixlore.dev>
In-Reply-To: <73780@nixpkgs.nixlore.dev>
References: <73780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73780/commits/3802c4962e54dd6110092a2ba3feee1d2ebf5a9e
X-GitHub-Login: h0m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 4c2d130d5a5d..a3a76f2cd558 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -347,7 +347,7 @@ let
         }
         trap cleanup EXIT
 
-        tmp=$(mktemp -d initrd-secrets.XXXXXXXXXX)
+        tmp=$(mktemp -d ''${TMPDIR:-/tmp}/initrd-secrets.XXXXXXXXXX)
 
         ${lib.concatStringsSep "\n" (mapAttrsToList (dest: source:
             let source' = if source == null then dest else toString source; in
