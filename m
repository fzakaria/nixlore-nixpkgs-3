From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages: phpmd
Date: Sun, 10 May 2020 16:27:30 +0000
Message-ID: <87387.rc422667335@nixpkgs.nixlore.dev>
In-Reply-To: <87387.patch.bd5f02af94ad@nixpkgs.nixlore.dev>
References: <87387@nixpkgs.nixlore.dev> <87387.patch.bd5f02af94ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87387#discussion_r422667335
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -202,7 +202,34 @@ in
> [...]
> +          --add-flags "$out/libexec/phpmd/phpmd.phar"
> +      '';
> +
> +      meta = with pkgs.lib; {
> +        description = "PHP code quality analyzer";
> +        license = licenses.bsd3;
> +        homepage = "https://phpmd.org/";
> +        maintainers = teams.php.members;

This phar file seems to throw errors on php73 and php72, so we should probably mark it as broken for those versions.

The following should do it nicely:
```suggestion
        maintainers = teams.php.members;
        broken = !isPhp74;
```
