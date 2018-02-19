From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: add more dictionaries and some documentation
Date: Mon, 19 Feb 2018 14:24:06 +0000
Message-ID: <34798.rc169089317@nixpkgs.nixlore.dev>
In-Reply-To: <34798.rc167400201@nixpkgs.nixlore.dev>
References: <34798@nixpkgs.nixlore.dev> <34798.rc167400201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34798#discussion_r169089317
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -1,137 +1,217 @@
> [...]
> +  ### Languages
> +
> +  ca = buildLang {
>      shortName = "ca-2.1.5-1";
>      fullName = "Catalan";
>      src = fetchurl {
> -      url = mirror://gnu/aspell/dict/ca/aspell6-ca-2.1.5-1.tar.bz2;
> +      url = "mirror://gnu/aspell/dict/ca/aspell6-ca-2.1.5-1.tar.bz2";

That's super annoying when upgrading a literal URL to a `${version}` or `${name}` one. Has this policy finally been written down somewhere?
