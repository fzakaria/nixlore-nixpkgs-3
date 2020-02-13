From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Thu, 13 Feb 2020 18:50:39 +0000
Message-ID: <80037.rc379052133@nixpkgs.nixlore.dev>
In-Reply-To: <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r379052133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/composer/fetchcomposer.nix b/pkgs/build-support/composer/fetchcomposer.nix
> @@ -0,0 +1,37 @@
> [...]
> +    # looking for isn't found.
> +    composer install -o
> +    mv vendor/ $out/
> +  '';
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = sha256;

It would be nice if this was not limited to `sha256` and supported SRI hashes like https://github.com/NixOS/nixpkgs/commit/267c8d6b2fea05bc811c8e2c2f4529b1436eeb9a (they are going to be more prominent with the advent of flakes).
