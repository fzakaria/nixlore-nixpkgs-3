From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 31 Jan 2018 03:18:16 +0000
Message-ID: <30284.rc164944618@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149315264@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149315264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r164944618
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,28 +35,56 @@ let
> [...]
> -    
> +
>      #                                                                             #
>      ############### ↑ Nix hook for sourcing /etc/fish/config.fish ↑ ###############
>    '';
>  
> +
> +  nixEnvironmentSetupScriptPrefix = "@NIX_STORE@/../var/nix/profiles/default/etc/profile.d";

> I’m not sure we even need to find the state dir. Can you point me to documentation by what these shell files are generated on each system?

The reason we need to find the state directory is because we need to find a Nix profile (the default profile, which gets the `nix.sh` and `nix-daemon.sh` files) before NIX_PROFILES is set. The state directory we only really need to find that default profile (instead of assuming it lives under `/nix/var/nix/...`, as that can change at compile time.

I don't think there's any documentation about it, but the files get put in the appropriate directories [here](https://github.com/NixOS/nix/blob/master/scripts/local.mk) and the templates for them are [here (for no Nix daemon)](https://github.com/NixOS/nix/blob/master/scripts/nix-profile.sh.in) and [here (to a Nix daemon)](https://github.com/NixOS/nix/blob/master/scripts/nix-profile-daemon.sh.in).
All I really need is a reliable place in which to find these shell scripts that Nix uses to set up the environment, both for NixOS and non-NixOS. I'm not invested in how it's exposed-- what I did here was find something that works for a typical Nix installation (i.e., any Nix which hasn't been compiled to use a non-default state directory).

> It feels to me like those are (undocumented) nix interna that shouldn’t be depended upon. So before we use them, the interface should be documented and standardized.

This is a fair point, and I should have followed through with it when I first read it. Who should I contact about this and how?
