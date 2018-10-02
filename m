From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 02 Oct 2018 16:44:26 +0000
Message-ID: <47636.rc222027517@nixpkgs.nixlore.dev>
In-Reply-To: <47636.rc221796704@nixpkgs.nixlore.dev>
References: <47636@nixpkgs.nixlore.dev> <47636.rc221796704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47636#discussion_r222027517
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -189,7 +189,92 @@ in
> [...]
> +              '';
> +            };
> +            speedFactor = mkOption {
> +              type = types.int;
> +              default = 1;
> +              description = ''
> +                Something at indicates how fast the machine is relative to an
> +                arbitrary norm???

might be best to use unsigned/ints.between 0 100/positive as type.
