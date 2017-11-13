From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Mon, 13 Nov 2017 20:40:05 +0000
Message-ID: <30284.rc150658335@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149315264@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149315264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r150658335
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

@Profpatsch I was just looking at the Nix package in Nixpkgs and it seems like maybe we could add `stateDir` to `nix.passthru` and then use that in the Fish package. Does that make sense? Alternatively, could we maybe expose it in the `stdenv` in its own right along side `$NIX_STORE` as something like `$NIX_STATE`?
