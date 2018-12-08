From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sat, 08 Dec 2018 20:11:00 +0000
Message-ID: <51109.rc240015116@nixpkgs.nixlore.dev>
In-Reply-To: <51109.rc239227670@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev> <51109.rc239227670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#discussion_r240015116
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -7,12 +16,18 @@ let
>    eval = import ./lib/eval-config.nix {
>      inherit system;
>      modules = [ configuration ];
> +    specialArgs = {
> +      inherit lib;
> +    };

Except that `lib` would then not propagate to the module arguments like you might expect. That argument is there as an optimization. In my lib overlays prototype I made that argument work as you expect, but this requires changes to `lib/modules.nix`, e.g. like this: `{ inherit config options; lib = args.lib or lib; } // specialArgs`.
