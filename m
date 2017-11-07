From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 07 Nov 2017 17:56:21 +0000
Message-ID: <30284.rc149452381@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149316326@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149316326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149452381
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -172,6 +172,13 @@ in
> [...]
>         '';
>  
> +    # The set-environment.sh script is exposed here for use by shells in
> +    # loading the essential Nix environment variables. It is loaded automatically
> +    # by Nixpkgs' fish package, but it can by used by other shells in and
> +    # outside of Nixpkgs. This is meant to be a path which can be used in common
> +    # among different Nix module systems, for example NixOS and nix-darwin.
> +    environment.etc."nix/support/set-environment.sh".source = "${system.build.setEnvironment}";

I have this set in this location because it's identical to the usual setEnvironment script and exposing it this way makes it usable by Nix packages which may not know whether or what module system they have. I'd like for it to potentially be usable by other non-POSIX shells which may have to resort to similar tricks if we're not to maintain several initialization scripts for Nix. (Elvish is the shell I have in mind.)

Maybe I should say I'm not gonna need it, call it `fish-set-environment.sh` and rename it only when it is actually used by another shell. What do you think?
