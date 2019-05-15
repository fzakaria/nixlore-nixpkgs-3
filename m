From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages: add php packages
Date: Wed, 15 May 2019 17:51:29 +0000
Message-ID: <61466.rc284377161@nixpkgs.nixlore.dev>
In-Reply-To: <61466.patch.0962aa7d544e@nixpkgs.nixlore.dev>
References: <61466@nixpkgs.nixlore.dev> <61466.patch.0962aa7d544e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61466#discussion_r284377161
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -380,6 +391,59 @@ let
> [...]
> +  pinba7 = assert !isPhp73; buildPecl rec {
> +    version = "1.1.1";
> +    pname = "pinba";
> +
> +    src = pkgs.fetchFromGitHub {
> +      owner = "tony2001";
> +      repo = "pinba_extension";
> +      rev = "225262582ed3fb6e8de6eb5ec5a8c666716385dc";

`rev = "RELEASE_1_1_1";` should do the same as this commit id. And be more clear that it matches the version number above.
