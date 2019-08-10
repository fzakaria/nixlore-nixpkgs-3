From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Sat, 10 Aug 2019 13:06:58 +0000
Message-ID: <66346.rc312702364@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc312350745@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc312350745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312702364
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gogoclient.nix b/nixos/modules/services/networking/gogoclient.nix
> @@ -34,7 +34,7 @@ in
>  
>        password = mkOption {
>          default = "";
> -        type = types.string;
> +        type = types.str;

Left this as `types.str` because the default is `""`
