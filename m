From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Wed, 05 Dec 2018 20:35:53 +0000
Message-ID: <51109.rc239227670@nixpkgs.nixlore.dev>
In-Reply-To: <51109.patch.cbbd839bc4c6@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev> <51109.patch.cbbd839bc4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#discussion_r239227670
X-GitHub-Login: infinisil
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

`eval-config.nix` takes a `lib` argument which you can use instead.
