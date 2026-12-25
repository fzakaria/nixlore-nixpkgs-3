From: "gbr-ufs" <gbr-ufs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:46:10 +0000
Message-ID: <607358.rc5057061989@nixpkgs.nixlore.dev>
In-Reply-To: <607358.rc5057005869@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.rc5057005869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057061989
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225204610.2rR5_3QFYWm1PbNq6Q8OiHnBTqWsoPxBnc6xA4PrTb0@z>

> diff --git a/pkgs/by-name/an/any2nix-website/package.nix b/pkgs/by-name/an/any2nix-website/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    cp -r --no-preserve=mode ${node_modules}/node_modules any2nix-website/
> +    cd any2nix-website
> +    bun build assets/js/index.js --outdir dist --minify
> +    bun build assets/css/index.css --outdir dist --minify
> +    rm -rf node_modules
> +    cd ..
> +  '';
> +  passthru.updateScript = nix-update-script { };

It seems I forgot to do this in the commit for the `any2nix-website` module, thanks.
