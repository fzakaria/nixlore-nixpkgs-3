From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Sat, 13 Oct 2018 15:15:53 +0000
Message-ID: <44441.rc224962693@nixpkgs.nixlore.dev>
In-Reply-To: <44441.rc224962380@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev> <44441.rc224962380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#discussion_r224962693
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -108,14 +108,18 @@ in
>      };
>  
>      environment.shellAliases = mkOption {
> -      default = {};
> +      default = mapAttrs (name: mkDefault) {
> +        ls = "ls --color=tty";
> +        ll = "ls -l";

Oh, right. Sorry.
