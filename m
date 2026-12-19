From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanone-kaffeesatz: build from source, use installFonts
Date: Sat, 19 Dec 2026 23:01:10 +0000
Message-ID: <531833.rc4990362900@nixpkgs.nixlore.dev>
In-Reply-To: <531833.rc4849747352@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.rc4849747352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4990362900
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219230110.nqk2i92Jj3aH4UUhYhGSoYzGY3XQ8jkJwYFfmk53uTA@z>

> diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
> @@ -1,32 +1,73 @@
> [...]
> +    installFonts
> +    python3Packages.fontmake
> +    python3Packages.fontbakery
> +    python3Packages.gftools
> +  ];
>  
> +  dontUseNinjaBuild = true;
> +  dontUseNinjaInstall = true;

yeah, I'd prefer calling `gftools` directly to avoid patching the Makefile. `gftools` already provides `fontmake` and `fontbakery` is only needed for tests
