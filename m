From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Mon, 06 Nov 2017 03:41:16 +0000
Message-ID: <30284.rc148988387@nixpkgs.nixlore.dev>
In-Reply-To: <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r148988387
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,28 +35,60 @@ let
> [...]
> -    and test -f /etc/fish/nixos-env-preinit.fish
> -    and source /etc/fish/nixos-env-preinit.fish
> -    and set -gx __fish_nixos_env_preinit_sourced 1
> -
> -    test -n "$NIX_PROFILES"
> -    and begin
> +    if builtin status --is-login
> +       or test -z "$__fish_nix_env_preinit_sourced" -a -z "$ETC_PROFILE_SOURCED" -a -z "$ETC_ZSHENV_SOURCED"

This duplication is maybe worth fixing now, maybe something to keep an eye on for later. 🤷‍♂️
