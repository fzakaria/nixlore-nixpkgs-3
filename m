From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove torch and related packages
Date: Sat, 28 Mar 2020 02:49:08 +0000
Message-ID: <83568.rc399609899@nixpkgs.nixlore.dev>
In-Reply-To: <83568.patch.698ec44e741e@nixpkgs.nixlore.dev>
References: <83568@nixpkgs.nixlore.dev> <83568.patch.698ec44e741e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83568#discussion_r399609899
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/torch/default.nix b/pkgs/development/libraries/torch/default.nix
> @@ -1,38 +0,0 @@
> [...]
> -  buildInputs = [
> -    luajit openblas imagemagick cmake curl fftw gnuplot unzip qt4
> -    libjpeg zeromq3 ncurses openssl libpng readline pkgconfig
> -    zlib libX11 which
> -  ];
> -
> -  src = fetchgit {
> -    url = "https://github.com/torch/distro";

We're running version `0.0pre20160820`, which hasn't built in a long time, and upstream https://github.com/torch/distro/blob/master/README.md says, as of 3 years ago:

> NOTE: Torch is not actively developed anymore and is in maintenance mode.
