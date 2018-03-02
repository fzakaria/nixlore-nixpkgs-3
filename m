From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is `nixUnstable` necessary to build Hydra?
Date: Fri, 02 Mar 2018 22:22:48 +0000
Message-ID: <36230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36230
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ask because we've discovered, recently, that Hydra is using `nix-1.12pre5788_e3013543` when we expected it to be using `nix-1.11.16` from the pinned `nixpkgs-17.09` we use to build our Hydra configuration.

We noticed this is because of the [`nixUnstable`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/hydra/default.nix#L1) argument to the function which returns the Hydra derivation, introduced in 3e63180 almost two years ago.

CC: @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36230
