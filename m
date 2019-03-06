From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Wed, 06 Mar 2019 02:48:49 +0000
Message-ID: <56933.rc262774351@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc262762376@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc262762376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r262774351
X-GitHub-Login: tobiasBora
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

Hum wait... When I remove it I get an error:

    builder for '/nix/store/d76y3x4k9bj6ffgpmlqddb47kvdl8jgc-perl5.28.1-shelldap-1.4.0.drv' failed to produce output path '/nix/store/2jflsx7yf73c4r820dbv91hmn2zgpswr-perl5.28.1-shelldap-1.4.0-devdoc'
    error: build of '/nix/store/d76y3x4k9bj6ffgpmlqddb47kvdl8jgc-perl5.28.1-shelldap-1.4.0.drv' failed

Maybe the `perlPackage` changes this default?
