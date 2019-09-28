From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Sat, 28 Sep 2019 11:22:54 +0000
Message-ID: <68608.rc329306979@nixpkgs.nixlore.dev>
In-Reply-To: <68608.rc329283894@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.rc329283894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r329306979
X-GitHub-Login: hedning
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

Not entirely sure. This happens after [`bin/gnome-session`](https://gitlab.gnome.org/GNOME/gnome-session/blob/master/gnome-session/gnome-session.in), which sets up the environment.  So at that point we want `__NIXOS_SET_ENVIRONMENT_DONE` to be propagated (eg. when running shells inside the session).
