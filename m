From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: fix darwin build
Date: Wed, 06 Sep 2017 21:38:36 +0000
Message-ID: <29044.rc137396878@nixpkgs.nixlore.dev>
In-Reply-To: <29044.patch.6748a50b98a4@nixpkgs.nixlore.dev>
References: <29044@nixpkgs.nixlore.dev> <29044.patch.6748a50b98a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29044#discussion_r137396878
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

Why isn't this just using `meta.platforms`? The derivation does appear to set `meta.platforms` to only support `x86_64-linux` too.
