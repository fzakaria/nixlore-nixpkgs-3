From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Do not overwrite the inherited environment
Date: Mon, 24 Apr 2017 10:51:01 +0000
Message-ID: <25173.rc112916330@nixpkgs.nixlore.dev>
In-Reply-To: <25173.rc112911541@nixpkgs.nixlore.dev>
References: <25173@nixpkgs.nixlore.dev> <25173.rc112911541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25173#discussion_r112916330
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -84,9 +84,11 @@ in
>  
>        set fish_function_path $fish_function_path ${pkgs.fish-foreign-env}/share/fish-foreign-env/functions
>  
> -      fenv source ${config.system.build.setEnvironment} > /dev/null ^&1
> -      fenv source /etc/fish/foreign-env/shellInit > /dev/null
> +      if status --is-login
> +        fenv source ${config.system.build.setEnvironment} > /dev/null ^&1

Fair point. Updated.
