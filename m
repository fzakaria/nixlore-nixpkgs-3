From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Wed, 06 Mar 2019 01:41:37 +0000
Message-ID: <56933.rc262762376@nixpkgs.nixlore.dev>
In-Reply-To: <56933.patch.dd76b3de6cf6@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.patch.dd76b3de6cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r262762376
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13472,6 +13472,30 @@ let
> [...]
> +    prePatch = ''
> +      touch Makefile.PL
> +    '';
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp shelldap $out/bin
> +    '';
> +    outputs = [ "out" ];

you don't need this one as it defaults to `out`.
