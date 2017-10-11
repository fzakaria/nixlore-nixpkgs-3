From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 15:13:01 +0000
Message-ID: <30284.rc144043275@nixpkgs.nixlore.dev>
In-Reply-To: <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r144043275
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,25 +35,55 @@ let
> [...]
> +      test -n "$nix_env_setup"
> +      and fenv source $nix_env_setup
> +
> +      # Restore fish_function_path so that it will be correctly set when we return to $__fish_datadir/config.fish (for Nixpkgs' Fish) or the snippet sourcing sequence (for external Fish with, e.g., Nix-Darwin)
> +      set fish_function_path $original_fish_function_path
> +      test -z "$fish_function_path"; and set -e fish_function_path
> +
> +      set -gx __fish_nix_env_preinit_sourced 1

**Question**: Is it correct to use -x here? I still feel uncertain about when we want to avoid duplicates vs. start a new clean environment.
