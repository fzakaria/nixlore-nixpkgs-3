From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Wed, 02 May 2018 20:05:43 +0000
Message-ID: <28206.rc185622303@nixpkgs.nixlore.dev>
In-Reply-To: <28206.patch.2fa1165e89db@nixpkgs.nixlore.dev>
References: <28206@nixpkgs.nixlore.dev> <28206.patch.2fa1165e89db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28206#discussion_r185622303
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -127,7 +127,8 @@ let
>        configurationName = config.boot.loader.grub.configurationName;
>  
>        # Needed by switch-to-configuration.
> -      perl = "${pkgs.perl}/bin/perl -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl";
> +
> +      perl = "${pkgs.perl}/bin/perl " + (concatMapStringsSep " " (lib: "-I${lib}/${pkgs.perl.libPrefix}") (with perlPackages; [ FileSlurp NetDBus XMLParser XMLTwig ]));

Right, this should probably be `pkgs.perlPackages`.
