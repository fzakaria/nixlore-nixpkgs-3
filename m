From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 11:46:32 +0000
Message-ID: <21150.rc92798673@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92798673
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +                  nss_wrapper ncurses Po4a http-parser jansson ];
> +
> +  makeFlags = [
> +    "SGML_CATALOG_FILES=${docbookFiles}"
> +  ];
> +
> +  installPhase = ''
> +    make install \

Why call `make` by hand? Instead I'd move all those flags to `makeFlags` and use `postInstall` -- you can use `$out` there as `$(out)`.
