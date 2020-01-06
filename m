From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd:_Explicitly_put_default_path_pack?= =?utf-8?q?ages_after_othe=E2=80=A6?=
Date: Mon, 06 Jan 2020 18:27:49 +0000
Message-ID: <77088.c571253373@nixpkgs.nixlore.dev>
In-Reply-To: <77088@nixpkgs.nixlore.dev>
References: <77088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77088#issuecomment-571253373
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Ah that's something slightly different: In that case systemd and openresolv are installed into a single environment with `buildEnv`. This creates a single package out of multiple ones, such that you can have `PATH=/run/current-system/sw/bin` and have many packages available. This lead to a collision because multiple ones are providing the same binary. This can be fixed with [priorities](https://github.com/NixOS/nixpkgs/pull/69397#issuecomment-535706689).

In this case however we have `PATH=/nix/store/...-systemd/bin:/nix/store/...-openresolv/bin`, so the packages are different in PATH, they're not joined into a single one. Instead now the ordering of them in `PATH` matters for which one gets chosen.
