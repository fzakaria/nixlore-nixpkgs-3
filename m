From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater: use nix-prefetch-url to get new hash
Date: Mon, 13 Nov 2017 21:09:25 +0000
Message-ID: <31627.rc150665445@nixpkgs.nixlore.dev>
In-Reply-To: <31627.patch.9a12f24f57ba@nixpkgs.nixlore.dev>
References: <31627@nixpkgs.nixlore.dev> <31627.patch.9a12f24f57ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31627#discussion_r150665445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -72,9 +72,7 @@ fi
>  
>  # If new hash not given on the command line, recalculate it ourselves.
>  if [ -z "$newHash" ]; then
> -    nix-build --no-out-link -A "$attr.src" 2>"$attr.fetchlog" >/dev/null || true
> -    # FIXME: use nix-build --hash here once https://github.com/NixOS/nix/issues/1172 is fixed
> -    newHash=$(tail -n2 "$attr.fetchlog" | grep "output path .* has .* hash .* when .* was expected" | head -n1 | tr -dc '\040-\177' | awk '{ print $(NF-4) }')
> +    newHash=$(nix-prefetch-url -A "$attr.src" 2>"$attr.fetchlog")

Also replaced hashes contained enclosing `'` characters before.
