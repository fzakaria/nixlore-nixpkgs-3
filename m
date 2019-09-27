From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Fri, 27 Sep 2019 23:51:34 +0000
Message-ID: <68608.rc329283894@nixpkgs.nixlore.dev>
In-Reply-To: <68608.patch.6e9c75ed046d@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.patch.6e9c75ed046d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r329283894
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/default.nix b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
> @@ -12,6 +12,17 @@ stdenv.mkDerivation rec {
> [...]
> +    # Fix debug spam when using systemd session
> +    # https://gitlab.gnome.org/GNOME/gnome-session/issues/31
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/gnome-session/commit/adfdf7f64f08fc07325f9332e9eba46974cc30ee.patch";
> +      sha256 = "0vjg77gpj3k63a5ffhsvv5m30lbj6cab35lhl4gpqxg4j2j3yy7y";
> +    })
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/gnome-session/commit/b7b24627485c520f873db4e918e217a76ededd8c.patch";

This patch borrows some code already in gdm that's for unsetting variables.
Is it possible we need to add 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gdm/reset-environment.patch
as well?
