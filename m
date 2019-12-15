From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sun, 15 Dec 2019 05:07:34 +0000
Message-ID: <75680.rc357953920@nixpkgs.nixlore.dev>
In-Reply-To: <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r357953920
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
> @@ -1,5 +1,16 @@
> [...]
>  
> +
> +let
> +
> +  # https://github.com/linuxmint/cjs/issues/80
> +  spidermonkey_52 = callPackage ./spidermonkey_52.nix {};
> +
> +in

I'd do this in the actual package expression.
