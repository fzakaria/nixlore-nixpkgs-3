From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: only wrap when pxgsettings exists
Date: Sat, 21 Sep 2019 04:23:29 +0000
Message-ID: <69184.rc326846629@nixpkgs.nixlore.dev>
In-Reply-To: <69184.rc326845167@nixpkgs.nixlore.dev>
References: <69184@nixpkgs.nixlore.dev> <69184.rc326845167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69184#discussion_r326846629
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -67,8 +67,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postFixup = ''
> -    # config_gnome3 uses the helper to find GNOME proxy settings
> -    wrapProgram $out/libexec/pxgsettings --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
> +    if [ -x "$out/libexec/pxgsettings" ]; then

yeah makes sense
