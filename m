From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Mon, 06 Nov 2017 05:31:26 +0000
Message-ID: <30284.rc148995231@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc148988387@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc148988387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r148995231
X-GitHub-Login: therealpxc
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

Maybe the various shells should have a variable in common they use for this. But that's an issue that involves other shells and other parts of Nixpkgs. I think we can set it aside.

When these lines were essentially part of the NixOS module, I checked these variables for the same reason that the NixOS module does: we don't want to clobber configuration made elsewhere in NixOS or redundantly source things that have already been sourced from other shells.

But here, it's only used for the basic `set-environment.sh` script, which doesn't really include any user configuration. And on non-NixOS, those variables might never be set anyway. Here, maybe it makes more sense to just check NIX_PROFILES.
