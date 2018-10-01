From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 21:20:44 +0000
Message-ID: <47610.rc221760568@nixpkgs.nixlore.dev>
In-Reply-To: <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r221760568
X-GitHub-Login: timokau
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

Are you sure there is no `--without` counterpart? Isn't that an autotools standard? Or are they not using autotools?
