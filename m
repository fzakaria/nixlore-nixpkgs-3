From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Mon, 06 Nov 2017 05:11:53 +0000
Message-ID: <30284.rc148993931@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc148988327@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc148988327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r148993931
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,28 +35,60 @@ let
> [...]
>      ############### ↑ Nix hook for sourcing /etc/fish/config.fish ↑ ###############
>    '';
>  
> +
> +  nixEnvironmentSetupScriptPrefix = "@NIX_STORE@/../var/nix/profiles/default/etc/profile.d";
> +  selectPosixPreInitScript = if hostPlatform.isDarwin then ''
> +    # anchor for indentation
> +        # Use `set -U nix_on_darwin_no_daemon` to tell Fish to use the single-user mode script instead

How can we discern whether Nix should be using a daemon at this point in the configuration? Ordinarily, the Nix user chooses whether to use a daemon or not by modifying their shell config to source one script or the other. They can't modify the config that gets rolled into `fish` inside the Nix store.

This seems like a pretty natural solution to me. Do you think we should read from a file instead?
