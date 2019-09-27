From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: add banner item
Date: Fri, 27 Sep 2019 13:11:30 +0000
Message-ID: <68887.rc329064094@nixpkgs.nixlore.dev>
In-Reply-To: <68887.patch.1835fc455bf1@nixpkgs.nixlore.dev>
References: <68887@nixpkgs.nixlore.dev> <68887.patch.1835fc455bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68887#discussion_r329064094
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -228,6 +228,14 @@ in
>          '';
>        };
>  
> +      banner = mkOption {
> +        type = types.lines;
> +        default = "";

I think `nullOr lines` with `default = null` would be better so people can set empty banners too.
