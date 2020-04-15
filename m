From: "chpio" <chpio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 15 Apr 2020 09:51:45 +0000
Message-ID: <83896.c613939443@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#issuecomment-613939443
X-GitHub-Login: chpio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, i have a custom extension, that i need for my script. The extension build seems to work, but it's not available in `php.packages`. Im relatively new to nix, so pardon me.

my nix shell:
```
let
	pkgs = import <nixpkgs> {};
	phpGeos = pkgs.stdenv.mkDerivation rec {
		pname = "php-geos";
		version = "1.0.0";
		meta = {
			description = "php binding for GEOS";
		};

		src = pkgs.fetchurl {
			url = "https://git.osgeo.org/gitea/geos/php-geos/archive/${version}.tar.gz";
			sha256 = "0d90z591s092ys0d9gww2xw8vsvcdl6jbc90cgc6avq27dx4xk89";
		};

		nativeBuildInputs = [ pkgs.autoconf pkgs.automake pkgs.php74base ];
		preConfigure = "phpize";

		buildInputs = [ pkgs.geos ];

		installPhase = ''
			mkdir -p $out/lib/php/extensions
			cp modules/geos.so $out/lib/php/extensions/geos.so
		'';
	};
	php = pkgs.php74.buildEnv {
		extensions = exts: pkgs.php74.enabledExtensions ++ [phpGeos];
	};
in
	pkgs.stdenv.mkDerivation {
		name = "...";
		buildInputs = [
			php
			php.packages.composer
		];
	}

```
i have assumed that all enabled extensions would be passed to packages. When i run `php -i` my ext shows up. But when running `/nix/store/pdllmyi9bdk7hc0bxgr8x01z27wgrdi9-php-with-extensions-7.4.4/bin/php -i` (the php bin that composer is run with) the ext is not listed.

My previous version had an `let phpPkgs = pkgs.phpPackages.override {php=php}`, this seems to not work anymore since this change (?).
