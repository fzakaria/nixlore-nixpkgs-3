From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos: alias the nixpkgs prefix to nixos
Date: Thu, 15 Nov 2018 20:19:12 +0000
Message-ID: <50427.patch.106732cd4176@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427/commits/106732cd41765700ed93090ea16cb1107deeebe0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alias the "nixos" channel to "nixpkgs" in `~/.nix-defexpr` on NixOS.
This allows for a migration path for both NixOS and non-NixOS users of
using the same nix-env command to install a package:

    nix-env -iA nixpkgs.hello

It means that we can start fixing our docs today to use the same prefix
everywhere.

As a downside it almost doubles the time of evaluating `nix-env -qaP`
and also doubles the entries in the list.

Instead, the user should be directed to use the new `nix search` command
which respects NIX_PATH, is fast and outputs only the "nixpkgs"
prefixes.
---
 nixos/modules/programs/shell.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
index 9842e2bef643..cc6556afb5a7 100644
--- a/nixos/modules/programs/shell.nix
+++ b/nixos/modules/programs/shell.nix
@@ -46,6 +46,14 @@ with lib;
                   ln -s /nix/var/nix/profiles/per-user/root/channels "$HOME/.nix-defexpr/channels_root"
               fi
           fi
+
+          # Alias the `nixpkgs` prefix to the `nixos` channel on NixOS
+          if [ ! -L "$HOME/.nix-defexpr/nixpkgs-compat/nixpkgs" ]; then
+            mkdir -p "$HOME/.nix-defexpr/nixpkgs-compat"
+            ln -s \
+              /nix/var/nix/profiles/per-user/root/channels/nixos \
+              "$HOME/.nix-defexpr/nixpkgs-compat/nixpkgs"
+          fi
         fi
       '';
 
