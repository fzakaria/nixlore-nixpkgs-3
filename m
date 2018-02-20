From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.8.3
Date: Tue, 20 Feb 2018 19:12:31 +0000
Message-ID: <35225.rc169427604@nixpkgs.nixlore.dev>
In-Reply-To: <35225.patch.f68622e94aeb@nixpkgs.nixlore.dev>
References: <35225@nixpkgs.nixlore.dev> <35225.patch.f68622e94aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35225#discussion_r169427604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -4,21 +4,25 @@ with rustPlatform;
> [...]
>    src = fetchurl {
>      url = "https://pijul.org/releases/${name}.tar.gz";
> -    sha256 = "00pi03yp2bgnjpsz2hgaapxfw2i4idbjqc88cagpvn4yr1612wqx";
> +    sha256 = "1xnl22gd9085q9a095z692pfz9zxg26bii5h64vraqlxmsirrvs5";
>    };
>  
> +  preBuild = ''
> +    cargo update

Will this work in sandbox?
