From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 14 Nov 2017 12:56:27 +0000
Message-ID: <30284.rc150824406@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149315264@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149315264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r150824406
X-GitHub-Login: Profpatsch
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

> maybe we could add stateDir to nix.passthru

I’m not sure we even need to find the state dir. Can you point me to documentation by what these shell files are generated on each system?
It feels to me like those are (undocumented) nix interna that shouldn’t be depended upon. So before we use them, the interface should be documented and standardized.
