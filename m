From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Regenerate
Date: Sat, 08 Dec 2018 16:33:24 +0000
Message-ID: <51613.rc240009514@nixpkgs.nixlore.dev>
In-Reply-To: <51613@nixpkgs.nixlore.dev>
References: <51613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51613#discussion_r240009514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -90,4 +90,13 @@ nodePackages // {
> [...]
>  
> +  # https://github.com/NixOS/nixpkgs/issues/51614
> +  quassel-webserver = nodePackages.quassel-webserver.override {
> +    meta.broken = true;
> +  };
> +
> +  # https://github.com/NixOS/nixpkgs/issues/51616
> +  meguca = nodePackages.meguca.override {

This one should be fixed now.
