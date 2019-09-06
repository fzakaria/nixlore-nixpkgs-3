From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Fri, 06 Sep 2019 07:32:40 +0000
Message-ID: <68175.rc321608757@nixpkgs.nixlore.dev>
In-Reply-To: <68175.rc321518632@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev> <68175.rc321518632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#discussion_r321608757
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -1,50 +1,95 @@
> [...]
> +      gnome2.pango
> +      gtk2-x11
> +      nspr
> +      nss
> +      stdenv.cc.cc
> +      zlib
> +    ] ++
> +    (with xlibs; [

Ah, that's why I couldn't find it in `all-packages.nix`. I wonder why `nix-locate` chose to display this one...
