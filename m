From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fped: init at unstable-2017-05-11
Date: Fri, 30 Nov 2018 22:56:27 +0000
Message-ID: <51285.rc238027602@nixpkgs.nixlore.dev>
In-Reply-To: <51285.patch.0e2d27f5af56@nixpkgs.nixlore.dev>
References: <51285@nixpkgs.nixlore.dev> <51285.patch.0e2d27f5af56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51285#discussion_r238027602
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fped/default.nix b/pkgs/applications/science/electronics/fped/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, flex, bison, fig2dev, imagemagick, netpbm, gtk2
> +, pkgconfig
> +}:
> +
> +with lib;
> +stdenv.mkDerivation rec {
> +  name = "fped-${version}";
> +  version = "2017-05-11";

Should be
```suggestion
  version = "unstable-2017-05-11";
```

> https://nixos.org/nixpkgs/manual/#sec-package-naming
