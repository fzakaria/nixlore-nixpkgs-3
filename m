From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Tue, 30 Jan 2018 03:26:26 +0000
Message-ID: <34351.rc164632531@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc164429748@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc164429748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r164632531
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -13,18 +13,18 @@
> [...]
> -
> +# exported via nix
>  my $debug = $ENV{'DEBUG'};
>  my $autoModules = $ENV{'AUTO_MODULES'};
>  my $preferBuiltin = $ENV{'PREFER_BUILTIN'};
> -    
> +my $ignoreConfigErrors = $ENV{'ignoreConfigErrors'};
> +my $buildFolder=$ENV{'BUILD_FOLDER'};

fixed
