From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Mon, 30 Sep 2019 14:31:56 +0000
Message-ID: <47636.rc329610082@nixpkgs.nixlore.dev>
In-Reply-To: <47636.patch.bef47ff9f33c@nixpkgs.nixlore.dev>
References: <47636@nixpkgs.nixlore.dev> <47636.patch.bef47ff9f33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47636#discussion_r329610082
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -189,7 +189,92 @@ in
> [...]
> +              default = [];
> +              description = ''
> +                The system types the build machine can execute derivations on.
> +              '';
> +            };
> +            sshKey = mkOption {
> +              type = types.string;
> +              default = "-";

Because of https://github.com/NixOS/nixpkgs/issues/69900, it would be a good idea to force this option to not have a value from the store. This can be done with an `apply = toString`
