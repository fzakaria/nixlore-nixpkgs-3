From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions: Add descriptions, homepage and license to all upstream extensions
Date: Fri, 01 May 2020 07:07:12 +0000
Message-ID: <86396.rc418441871@nixpkgs.nixlore.dev>
In-Reply-To: <86396.rc418328932@nixpkgs.nixlore.dev>
References: <86396@nixpkgs.nixlore.dev> <86396.rc418328932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86396#discussion_r418441871
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -829,7 +829,10 @@ in
>                                . $dev/include/
>        '';
>  
> -      meta.maintainers = lib.teams.php.members;
> +      meta = {
> +        description = "PHP upstream extension: ${name}";
> +        inherit (php.meta) maintainers homepage license;
> +      };

These aren't arbitrary though, it's added in the `mkExtension` function which is only executed on the upstream ones that is built from the php source.

And maintainers won't override for other extensions either for the same reason as above :)
