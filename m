From: "ryan4729" <ryan4729@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/shell.nix: retain defexpr symlink
Date: Thu, 05 Dec 2019 20:00:41 +0000
Message-ID: <75060.patch.e70b3d1ac0b8@nixpkgs.nixlore.dev>
In-Reply-To: <75060@nixpkgs.nixlore.dev>
References: <75060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75060/commits/e70b3d1ac0b8ea9ea0f05af682327cf2bce00e44
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the script would delete and recreate .nix-defexpr when it was a symlink
---
 nixos/modules/programs/shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
index b7f7b91b5fbe..f8025c9586bb 100644
--- a/nixos/modules/programs/shell.nix
+++ b/nixos/modules/programs/shell.nix
@@ -39,7 +39,7 @@ with lib;
           fi
 
           # Set up a default Nix expression from which to install stuff.
-          if [ ! -e "$HOME/.nix-defexpr" -o -L "$HOME/.nix-defexpr" ]; then
+          if [ ! \( -e "$HOME/.nix-defexpr" -o -L "$HOME/.nix-defexpr" \) ]; then
               rm -f "$HOME/.nix-defexpr"
               mkdir -p "$HOME/.nix-defexpr"
               if [ "$USER" != root ]; then
