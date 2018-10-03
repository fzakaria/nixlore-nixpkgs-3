From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Wed, 03 Oct 2018 17:00:28 +0000
Message-ID: <47610.rc222389049@nixpkgs.nixlore.dev>
In-Reply-To: <47610.rc221761079@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.rc221761079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r222389049
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -33,11 +49,24 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  configureFlags =
> +    let
> +      inherit (stdenv.lib) enableFeature optional;
> +      withOptional = feat: value: optional (value != null) "--with-${feat}=${value}";
> +    in [
> +      "--enable-parallel"
> +      (enableFeature enableGnome     "gnome")

[enableFeature](https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L424) doesn't produce assignments, so you'll get either `--enable-{feature}` or `--disable-{feature}`.
