From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 15:08:53 +0000
Message-ID: <30284.rc144042011@nixpkgs.nixlore.dev>
In-Reply-To: <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r144042011
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,25 +35,55 @@ let
> [...]
> +        and set script_selection nix-daemon.sh
> +
> +        set nix_env_setup $common_prefix/$script_selection
> +      end
> +
> +
> +      # This happens before $__fish_datadir/config.fish sets fish_function_path, so it is currently
> +      # unset. We set it and then completely erase it, leaving its configuration to $__fish_datadir/config.fish

**Suggestion**: Change "completely erase" to "reset," since we aren't running `set -e` below. (I think this comment might have been copied over from the nix-darwin module?)
