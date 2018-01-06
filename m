From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 05:58:42 +0000
Message-ID: <33459.rc160018657@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#discussion_r160018657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -12,22 +12,47 @@ stdenv.mkDerivation rec {
> [...]
>        "-DWITH_MOZJS=ON"
>        "-DPYTHON2_SITEPKG_DIR=$out/${python2.sitePackages}"
>        "-DPYTHON3_SITEPKG_DIR=$out/${python3.sitePackages}"
> +      ${lib.optionalString stdenv.isDarwin ''
> +        "-DMP_MACOSX=NO"
> +        "-DWITH_WEBKIT=NO"
> +        "-DWITH_WEBKIT3=NO"
> +      ''}

Actually, I would move all the flags except for the ones containing `$out` to `cmakeFlags` attribute in the derivation, this is affront to my sense of aesthetics 😉
