From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 15:23:35 +0000
Message-ID: <30284.rc144046946@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc144042011@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc144042011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r144046946
X-GitHub-Login: therealpxc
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

So replying to any of these via email from my phone was a mistake. But yeah, erasing it in case it is empty may be unnecessary and at any rate the language of complete erasure is no longer accurate.
