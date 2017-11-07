From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 07 Nov 2017 09:50:18 +0000
Message-ID: <30284.rc149316326@nixpkgs.nixlore.dev>
In-Reply-To: <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149316326
X-GitHub-Login: Profpatsch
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

Would rename to `nix/support/fish-set-environment.sh`.
