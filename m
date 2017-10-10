From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 22:27:09 +0000
Message-ID: <30284.rc143869595@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc143861900@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc143861900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r143869595
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,25 +35,55 @@ let
> [...]
> +      set -l nix_env_setup
> +      # If we have a configuration provided by a NixOS or Nix-Darwin administrator, prefer it.
> +      if test -f /etc/nix/support/set-environment.sh
> +        set nix_env_setup /etc/nix/support/set-environment.sh
> +      else
> +        set -l common_prefix @NIX_STORE/../var/nix/profiles/default/etc/profile.d
> +        set -l script_selection nix.sh
> +a

@yurrriq is that with the `set-environment.sh` file present? I just rebuilt Fish after finding the typos you identified and manually mangled the `/etc/nix/support/set-environment.sh` link so that it would revert to the non-nix-darwin behavior, and everything worked fine.

Everything continues to work when it's using nix-darwin.

Did you remember to rebase the nix-darwin from Colin's PR against current? Those setEnvironment changes need to be in place; the existing state of the PR isn't enough.
