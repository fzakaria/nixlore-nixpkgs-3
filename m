From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Wed, 03 Oct 2018 16:58:29 +0000
Message-ID: <47610.rc222388421@nixpkgs.nixlore.dev>
In-Reply-To: <47610.rc221760568@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.rc221760568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r222388421
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -33,11 +49,24 @@ stdenv.mkDerivation rec {
> [...]
> -    "--disable-gtk_legacy"
> -    "--disable-gtk_next"
> -    "--disable-unity"
> -  ];
> +  configureFlags =
> +    let
> +      inherit (stdenv.lib) enableFeature optional;
> +      withOptional = feat: value: optional (value != null) "--with-${feat}=${value}";

They are using autotools, but these options are provided via [custom m4 scripts](https://github.com/adapta-project/adapta-gtk-theme/blob/master/m4/adapta-color-scheme.m4). These are simple customization options, not feature flags.
