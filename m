From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.maxminddb: Init at 1.5.0
Date: Tue, 03 Dec 2019 02:01:55 +0000
Message-ID: <73579.rc352952449@nixpkgs.nixlore.dev>
In-Reply-To: <73579.patch.5b20f660f6ee@nixpkgs.nixlore.dev>
References: <73579@nixpkgs.nixlore.dev> <73579.patch.5b20f660f6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73579#discussion_r352952449
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -196,6 +196,28 @@ let
> [...]
> +      repo = "MaxMind-DB-Reader-php";
> +      rev = "v${version}";
> +      sha256 = "1ilgpx36rgihjr8s4bvkbms5hl6xy7mymna3ym2bl4lb15vkr0sm";
> +    };
> +
> +    buildInputs = [ libmaxminddb ];
> +    # Code is in ext/
> +    prePatch = "cd ext";

`sourceRoot` no good in this case?
