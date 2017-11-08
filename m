From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 08 Nov 2017 17:40:55 +0000
Message-ID: <30284.rc149743067@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149316326@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149316326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149743067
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

Well, `set-environment` is roughly the equivalent of the `profile.d/nix.sh` script on NixOS and in nix-darwin. The idea is that Fish installed via Nix should at a minimum ‘just work’ with the very basics of Nix (setting up the `NIX_…` environment variables and adding the Nix profile directories to the `PATH`.

This PR adds functionality that makes Fish-from-Nixpkgs usable as a login shell OOTB on non-NixOS. Exposing the `setEnvironment` file allows NixOS to have the same level of functionality prior to enabling the NixOS module. But the NixOS module still adds properly NixOS-specific functionality, like reading all the global shell configurations.

For the feature to work the same way across NixOS and non-NixOS, something equivalent to the `profile.d/nix.sh` file for NixOS has to be exposed prior to user configuration, and as far as I can tell `setEnvironment` is it.
