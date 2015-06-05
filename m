From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Fri, 05 Jun 2015 11:09:47 +0000
Message-ID: <8160.c109259522@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-109259522
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos-rebuild certainly first builds new nix and then uses the result to evaluate the system (by default). That's fine. However, consider that `nixos-rebuild build` might be building system meant for a different machine, so many of `nix.conf` options might be plainly wrong. (It's not a typical case, I admit, perhaps except for nixops users.)

For `nixos-rebuild`**`switch`** it would be safe, I think (and `test`/`boot`, too). We might add an option to force it with `nixos-rebuild build` as well, just as we have `--no-build-nix`.
