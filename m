From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pazi: init
Date: Tue, 14 May 2019 00:49:37 +0000
Message-ID: <60324.rc283589414@nixpkgs.nixlore.dev>
In-Reply-To: <60324.patch.bdebcd183bdb@nixpkgs.nixlore.dev>
References: <60324@nixpkgs.nixlore.dev> <60324.patch.bdebcd183bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60324#discussion_r283589414
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pazi.nix b/nixos/modules/programs/pazi.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.pazi ];
> +
> +    programs.bash.interactiveShellInit = "source ${pkgs.pazi}/share/pazi.bash";
> +    programs.fish.interactiveShellInit = "source ${pkgs.pazi}/share/pazi.fish";
> +    programs.zsh.interactiveShellInit = "source ${pkgs.pazi}/share/pazi.zsh";

I'd much rather have some conventions for where to put stuff that should be auto-sourced. Then people could just do `systemPackages = [ pkgs.pazi ]` and their shell would load it because pazi.* appears in some /run/current-system/sw/share/* path. This would then also work for `nix-env` and on non-NixOS systems.
