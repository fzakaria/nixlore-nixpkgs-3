From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Sat, 02 Jun 2018 03:37:37 +0000
Message-ID: <41365.rc192548311@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r192548311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -2,15 +2,16 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "02483nscxc695j9b92clcdf0xb7xkfjry09kqdkkhkzl3vdcj039";
>    };
>  
> +  # FIXME: Please build with Meson after https://github.com/fribidi/fribidi/issues/79 solved
>    nativeBuildInputs = [ autoreconfHook pkgconfig ];
>  
>    # Configure script checks for glib, but it is only used for tests.

glib dependency was removed i 1.0.2.
