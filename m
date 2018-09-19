From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Wed, 19 Sep 2018 06:32:46 +0000
Message-ID: <46139.rc218681844@nixpkgs.nixlore.dev>
In-Reply-To: <46139.rc218679305@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev> <46139.rc218679305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#discussion_r218681844
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gnaf-loader/default.nix b/pkgs/tools/misc/gnaf-loader/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sed \
> +      -i \
> +      '1s;^;#!/usr/bin/env python\n;' \
> +      $out/load-gnaf.py
> +    chmod u+x,g+x,o+x $out/load-gnaf.py
> +    makeWrapper \
> +      $out/load-gnaf.py \
> +      $out/bin/load-gnaf.py \

Even when the source script is just `load-gnaf.py`? Are you suggesting we make the wrapper `load-gnaf`?
