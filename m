From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.thefuck: support shells that don't use `/etc/profile`
Date: Sun, 23 Jul 2017 08:31:10 +0000
Message-ID: <27578.rc128913421@nixpkgs.nixlore.dev>
In-Reply-To: <27578.patch.26655f505ff7@nixpkgs.nixlore.dev>
References: <27578@nixpkgs.nixlore.dev> <27578.patch.26655f505ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27578#discussion_r128913421
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thefuck.nix b/nixos/modules/programs/thefuck.nix
> @@ -24,8 +29,9 @@ in
> [...]
>        environment.systemPackages = with pkgs; [ thefuck ];
> -      environment.shellInit = ''
> -        eval $(${pkgs.thefuck}/bin/thefuck --alias ${cfg.alias})
> -      '';
> +      environment.shellInit = initScript;
> +
> +      programs.zsh.shellInit = mkIf prg.zsh.enable initScript;
> +      programs.fish.shellInit = mkIf prg.fish.enable initScript;

Did you test this with fish?
The syntax looks differently here: https://github.com/nvbn/thefuck/wiki/Shell-aliases#fish
