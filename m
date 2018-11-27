From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 01:47:09 +0000
Message-ID: <51091.rc236493658@nixpkgs.nixlore.dev>
In-Reply-To: <51091.patch.ec3d829257d3@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev> <51091.patch.ec3d829257d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#discussion_r236493658
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -223,35 +226,19 @@ let
> [...]
> -  #
> -  # The bug so far is present in 7.1.21, 7.1.22, 7.1.23, 7.2.9, 7.2.10, 7.2.11.
> +  php71 = generic {
> +    version = "7.1.23";
> +    sha256 = "0jyc5q666xh808sgy78cfylkhy5ma2zdg88jlxhagyphv23aly9d";
> +
> +    # https://bugs.php.net/bug.php?id=76826
> +    extraPatches = optional stdenv.isDarwin [ ./php71-darwin-isfinite.patch ];

The `[]` brackets are useless here, they're already added by `optional`, so `patches` ends up containing `[ ./fix-paths-php7.patch [ ./php71-darwin-isfinite.patch ] ]`, which I guess nix handles correctly, but… :)
