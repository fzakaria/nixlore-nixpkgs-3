From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Sat, 17 Nov 2018 19:13:30 +0000
Message-ID: <50427.c439640477@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439640477
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as the command uses NIX_PATH instead of the old `~/.nix-defexprs` it won't be impacted. I think that if the command uses `~/.nix-defexprs` but specifies the prefix it won't be impacted either.

Not impacted by this PR:
* any of the new `nix` commands
* nixos-rebuild
* nix-build
* explicit `<nixpkgs>` imports

Impacted:
* `nix-env -qaP`

TODO: test the following commands:
* [ ] `nix-env -iA nixos.hello` (how to test this?)
* [ ] `nix-shell -p hello` (how to test this?)

Did I miss anything?
