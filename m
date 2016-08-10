From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge container configurations correctly.
Date: Wed, 10 Aug 2016 12:21:20 +0000
Message-ID: <17365.c238850036@nixpkgs.nixlore.dev>
In-Reply-To: <17365@nixpkgs.nixlore.dev>
References: <17365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17365#issuecomment-238850036
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Well, config is used by the module system, and also as an option name. I see no conflict as you can access the config option with config.config, right ?
If we remove the config option from the submodule, how would we configure the container ?

eval-config.nix should not be necessary, but is helpful here because it pulls all NixOS modules in the definition of the submodule. How would you do that with `types.submodule` ?
That file also takes into acount "NIXOS_EXTRA_MODULE_PATH". Should we duplicate its content ?

All in all, we need your help to understand @shlevy's comment in https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/eval-config.nix#L5-L10, outlining that containers _could_ use types.submodule, but also implying that it is not possible right now.
