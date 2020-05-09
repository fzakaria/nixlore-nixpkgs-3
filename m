From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages: phpmd
Date: Sat, 09 May 2020 14:34:39 +0000
Message-ID: <87387.rc422502828@nixpkgs.nixlore.dev>
In-Reply-To: <87387.patch.bd5f02af94ad@nixpkgs.nixlore.dev>
References: <87387@nixpkgs.nixlore.dev> <87387.patch.bd5f02af94ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87387#discussion_r422502828
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -202,7 +202,34 @@ in
> [...]
> +        makeWrapper ${php}/bin/php $out/bin/phpmd \
> +          --add-flags "$out/libexec/phpmd/phpmd.phar"
> +      '';
> +
> +      meta = with pkgs.lib; {
> +        description = "PHP coding quality analizer";
> +        license = licenses.bsd3;
> +        homepage = "https://github.com/phpmd/";

I would say that `https://phpmd.org/` would be more correct as website
