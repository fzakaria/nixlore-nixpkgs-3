From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Wed, 19 Sep 2018 06:20:45 +0000
Message-ID: <46139.rc218679699@nixpkgs.nixlore.dev>
In-Reply-To: <46139.patch.8ee2cff3a207@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev> <46139.patch.8ee2cff3a207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#discussion_r218679699
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gnaf-loader/default.nix b/pkgs/tools/misc/gnaf-loader/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      -i \
> +      '1s;^;#!/usr/bin/env python\n;' \
> +      $out/load-gnaf.py
> +    chmod u+x,g+x,o+x $out/load-gnaf.py
> +    makeWrapper \
> +      $out/load-gnaf.py \
> +      $out/bin/load-gnaf.py \
> +      --set PYTHONPATH "$PYTHONPATH" \

Do the scripts have a shebang? Add `python3.withPackages(ps: with ps; [ psycopg2 ]` to `buildInputs` and `patchShebangs` will handle it.
