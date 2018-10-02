From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 02 Oct 2018 00:31:35 +0000
Message-ID: <47636.rc221797078@nixpkgs.nixlore.dev>
In-Reply-To: <47636.patch.bef47ff9f33c@nixpkgs.nixlore.dev>
References: <47636@nixpkgs.nixlore.dev> <47636.patch.bef47ff9f33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47636#discussion_r221797078
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -189,7 +189,92 @@ in
> [...]
> +                null if multiple are supported.
> +              '';
> +            };
> +            systems = mkOption {
> +              type = types.listOf types.string;
> +              default = [];
> +              description = ''
> +                The system types the build machine can execute derivations on.

How about some examples on the above two?
