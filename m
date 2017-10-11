From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 15:30:07 +0000
Message-ID: <30284.rc144048968@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc144043275@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc144043275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r144048968
X-GitHub-Login: therealpxc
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

Yes. Without this, new shells can't inherit any environment changes, for example, to PATH-- ever. This is because all the Nix initialization scripts set it outright instead of basing it on the existing PATH. Lacking this check breaks impure `nix-shell` environments, among other things, and `set -gx` is equivalent to the `export` as it is used in similar checks our scripts (in NixOS) for other shells.

Additionally, if you go a few lines up, you'll see that the `__fish_nix_env_preinit_sourced` variable is not even read for login shells. So to ensure that you get a clean environment, you can use `fish -l` and you're guaranteed to get one. :-)
