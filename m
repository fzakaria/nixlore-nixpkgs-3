From: "faho" <faho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Fri, 05 May 2017 01:08:26 +0000
Message-ID: <24314.rc114919122@nixpkgs.nixlore.dev>
In-Reply-To: <24314.patch.52d8f1bc1c9f@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev> <24314.patch.52d8f1bc1c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#discussion_r114919122
X-GitHub-Login: faho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -79,31 +103,72 @@ in
> [...]
> +
> +        # and leave a note to our children to spare them the same work
> +        set -gx __fish_nixos_interactive_config_sourced 1
>        end
>  
> -      if status --is-interactive
> +      # if our parent shell didn't source the login config, do it
> +      status --is-interactive; and not set -q __fish_nixos_login_config_sourced

These variable names are switched around - the "login" one should belong to the `status --is-login` block, I think.
