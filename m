From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 13:04:17 +0000
Message-ID: <53300.rc245477373@nixpkgs.nixlore.dev>
In-Reply-To: <53300.r189596408@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.r189596408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245477373
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/builds.nix b/pkgs/games/openra/builds.nix
> @@ -0,0 +1,33 @@
> [...]
> +let
> +  f = import ./common.nix;
> +  common = f (builtins.intersectAttrs (builtins.functionArgs f) pkgs // {
> +    lua = pkgs.lua5_1;
> +    inherit (pkgs.gnome3) zenity;
> +  });
> +
> +  buildOpenRASet = f: args: builtins.mapAttrs (name: value: if builtins.isFunction value then value name else value) (f ({

Document what `f` and `args` are.
