From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Tue, 20 Nov 2018 16:14:52 +0000
Message-ID: <49734.rc235069136@nixpkgs.nixlore.dev>
In-Reply-To: <49734.rc234599698@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.rc234599698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r235069136
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -29,65 +31,131 @@ in
> [...]
> +        # set to null, specified that the user is not interested on doing nothing
> +        # with the hooks
> +        let
> +          dockHook = if cfg.dockHook == null then "exit 0" else cfg.dockHook;
> +          undockHook = if cfg.undockHook == null then "exit 0" else cfg.undockHook;
> +          inherit(pkgs) writeScript;
> +        in
> +        pkgs.dockd.override {

I though the patch was to replace it with `getenv` but I must have been thinking about another package. Sorry about that. Using `getenv` would be an improvement, but considering the relative importance and size of `dockd`, I think your solution is already sufficient.
