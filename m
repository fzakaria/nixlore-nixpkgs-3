From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Mon, 25 Apr 2022 16:30:49 +0000
Message-ID: <8160.c1108790900@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-1108790900
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in a flake only the config can be built like this `nix build '.#nixosConfigurations.vm.config.environment.etc."nix/nix.conf".source' --print-out-paths --no-link`

so we can use that in addition to https://nixos.org/manual/nix/stable/command-ref/env-common.html?highlight=NIX_CONFIG#common-environment-variables

to do 
```
NIX_CONFIG=$(cat $(nix build '.#nixosConfigurations.vm.config.environment.etc."nix/nix.conf".source' --print-out-paths --no-link)) nix show-config
```
