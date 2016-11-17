From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt: better organize system packages
Date: Thu, 17 Nov 2016 12:32:12 +0000
Message-ID: <20492.rc88442650@nixpkgs.nixlore.dev>
In-Reply-To: <20492.rc88441647@nixpkgs.nixlore.dev>
References: <20492@nixpkgs.nixlore.dev> <20492.rc88441647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20492#discussion_r88442650
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
> @@ -4,6 +4,15 @@ with lib;
> [...]
>  let
>  
> +  # Remove packages of ys from xs, based on their names
> +  removePackagesByName = xs: ys:
> +    let
> +      pkgName = drv: (builtins.parseDrvName drv.name).name;
> +      ysNames = map pkgName ys;
> +      res = (filter (x: !(builtins.elem (pkgName x) ysNames)) xs);

Done.
