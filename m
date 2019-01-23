From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Wed, 23 Jan 2019 19:03:10 +0000
Message-ID: <48740.rc250330188@nixpkgs.nixlore.dev>
In-Reply-To: <48740.r195688479@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.r195688479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r250330188
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/generate.sh b/pkgs/applications/video/mirakurun/generate.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix
> +
> +# development packages are needed to build EPGStation
> +node2nix -8 -i package.json \

Don't use node2nix in nixpkgs, look up in the nixpkgs manual for node packages are packaged.
