From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Mon, 05 Mar 2018 16:40:29 +0000
Message-ID: <28206.rc172249797@nixpkgs.nixlore.dev>
In-Reply-To: <28206.rc172108534@nixpkgs.nixlore.dev>
References: <28206@nixpkgs.nixlore.dev> <28206.rc172108534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28206#discussion_r172249797
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -127,7 +127,7 @@ let
>        configurationName = config.boot.loader.grub.configurationName;
>  
>        # Needed by switch-to-configuration.
> -      perl = "${pkgs.perl}/bin/perl -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl";
> +      perl = "${pkgs.perl}/bin/perl -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl -I${pkgs.perlPackages.NetDBus}/lib/perl5/site_perl -I${pkgs.perlPackages.XMLParser}/lib/perl5/site_perl -I${pkgs.perlPackages.XMLTwig}/lib/perl5/site_perl";

I don't know of one, and digging around naively didn't find me it. I could most definitely write one, though.
