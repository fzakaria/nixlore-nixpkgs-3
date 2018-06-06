From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 08:04:29 +0000
Message-ID: <41365.rc193324956@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193324956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -1,21 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "02483nscxc695j9b92clcdf0xb7xkfjry09kqdkkhkzl3vdcj039";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> -
> -  # Configure script checks for glib, but it is only used for tests.
> +  nativeBuildInputs = [ removeReferencesTo meson ninja pkgconfig ];

`removeReferencesTo` is not used.
