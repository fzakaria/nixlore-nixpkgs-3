From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 15:32:15 +0000
Message-ID: <30284.rc144049624@nixpkgs.nixlore.dev>
In-Reply-To: <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r144049624
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,25 +35,55 @@ let
> [...]
> +      # If we have a configuration provided by a NixOS or Nix-Darwin administrator, prefer it.
> +      if test -f /etc/nix/support/set-environment.sh
> +        set nix_env_setup /etc/nix/support/set-environment.sh
> +      else
> +        set -l common_prefix @NIX_STORE@/../var/nix/profiles/default/etc/profile.d
> +        set -l script_selection nix.sh
> +
> +        string match -q (${coreutils}/bin/uname) Darwin

I wrote this this way because at the time it felt like the easiest way to test the behavior that I want, but this is dumb because we already know at build time whether this Fish will run on Darwin or not. This should just be handled with some conditional in the Nix expression itself so that the correct behavior gets in-lined for Darwin and for other platforms.
