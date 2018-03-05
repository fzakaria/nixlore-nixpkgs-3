From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: Fix build on non-NixOS systems
Date: Mon, 05 Mar 2018 23:10:09 +0000
Message-ID: <36323.rc172360741@nixpkgs.nixlore.dev>
In-Reply-To: <36323.patch.8ad2cb1d0cc9@nixpkgs.nixlore.dev>
References: <36323@nixpkgs.nixlore.dev> <36323.patch.8ad2cb1d0cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36323#discussion_r172360741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -31,6 +31,9 @@ buildPythonPackage rec {
>      ++ stdenv.lib.optionals (isPyPy) [ tk libX11 ];
>  
>    # NOTE: we use LCMS_ROOT as WEBP root since there is not other setting for webp.
> +  # NOTE: we patch the `disable_platform_guessing` setting here, instead of
> +  # passing the `--disable-platform-guessing` command-line option, since the
> +  # command-line option doesn't work when we run tests.

Can you also summarize here briefly why, this has to be patched? Basically what you wrote in the commit message.
