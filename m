From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Tue, 18 Feb 2020 15:42:21 +0000
Message-ID: <80037.rc380754838@nixpkgs.nixlore.dev>
In-Reply-To: <80037.rc379052133@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.rc379052133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r380754838
X-GitHub-Login: davidtwco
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

I've modified the derivations to allow the `outputHashAlgo` attribute to be provided too.
