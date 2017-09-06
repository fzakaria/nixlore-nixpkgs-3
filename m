From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: fix darwin build
Date: Wed, 06 Sep 2017 21:39:20 +0000
Message-ID: <29044.rc137397014@nixpkgs.nixlore.dev>
In-Reply-To: <29044.rc137396878@nixpkgs.nixlore.dev>
References: <29044@nixpkgs.nixlore.dev> <29044.rc137396878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29044#discussion_r137397014
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -9,6 +9,8 @@
>  assert releaseType == "alpha"
>      || releaseType == "headless"
>      || releaseType == "demo";
> +assert stdenv.system == "x86_64-linux"

I'm also not sure how an assertion that `stdenv.system` is linux would work on Darwin...
