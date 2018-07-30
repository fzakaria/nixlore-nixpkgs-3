From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 22:20:27 +0000
Message-ID: <44217.rc206341045@nixpkgs.nixlore.dev>
In-Reply-To: <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206341045
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -36,33 +39,34 @@ in stdenv.mkDerivation {
> [...]
>    prePatch = ''
> -    sed -i 's@/usr/bin/env python3@${python3}/bin/python3@g' build-aux/meson/post_install.py
> +    patchShebangs build-aux/meson/post_install.py
>    '';
>  
>    patches = [
>      ./python-libprefix.patch
> +    ./flatpak-deps.patch

Could you send this upstream and add a comment with a link here?
