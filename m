From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos 18.03 error: cannot add path '/nix/store/...-users-groups.json' because it lacks a valid signature
Date: Sun, 15 Apr 2018 21:20:17 +0000
Message-ID: <38975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38975
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some machines which I manage with nixos.

As nixos-rebuild doesn't have --use-substitutes option, I use the following
commands to upgrade the remote machines:

   X=$(nix-build '<nixpkgs/nixos>' -I nixpkgs=$1 -I
nixos-config=./$2/configuration.nix -A system --no-out-link --show-trace)
   nix-copy-closure --sign --use-substitutes --to $2 $X
   ssh $2 sudo $X/bin/switch-to-configuration switch

This has been working very well until nixos 18.03.

However, once a machine is on nixos 18.03, I get the following error:

   error: cannot add path
'/nix/store/6v4qhrwc69nqjr7mf8w1qlyq6f9gapfk-users-groups.json' because it lacks a
valid signature

Any ideas, how to make this work again?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38975
