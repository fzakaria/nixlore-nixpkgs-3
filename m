From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 08 Nov 2017 13:21:28 +0000
Message-ID: <30284.rc149665428@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149315264@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149315264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149665428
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

Even more interesting: there is no `/default/etc/profile.d` on my system. Where/When should it exist? Can we factor that logic out to be more semantic instead of doing brittle bash if/then/else checks?
