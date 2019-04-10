From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cask: init at 0.8.4
Date: Wed, 10 Apr 2019 14:06:48 +0000
Message-ID: <58635.rc273978785@nixpkgs.nixlore.dev>
In-Reply-To: <58635.patch.a9e46c8cba6a@nixpkgs.nixlore.dev>
References: <58635@nixpkgs.nixlore.dev> <58635.patch.a9e46c8cba6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58635#discussion_r273978785
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cask/default.nix b/pkgs/development/tools/cask/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "0.8.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/cask/cask/archive/v${version}.tar.gz";
> +    sha256 = "02f8bb20b33b23fb11e7d2a1d282519dfdb8b3090b9672448b8c2c2cacd3e478";
> +  };
> +
> +  doCheck = true;

btw, a possible build phase would be to compile the `*.el` files to `*.elc`, which would improve startup speed.
