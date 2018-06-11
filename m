From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: add xsetroot and alsaUtils as runtime deps
Date: Mon, 11 Jun 2018 00:58:20 +0000
Message-ID: <41815.rc194276315@nixpkgs.nixlore.dev>
In-Reply-To: <41815.patch.4d486949019b@nixpkgs.nixlore.dev>
References: <41815@nixpkgs.nixlore.dev> <41815.patch.4d486949019b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41815#discussion_r194276315
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
> @@ -1,4 +1,9 @@
> -{ stdenv, rustPlatform, fetchFromGitHub, dbus, gdk_pixbuf, libnotify, pkgconfig }:
> +{ stdenv, rustPlatform, fetchFromGitHub, dbus, gdk_pixbuf, libnotify, pkgconfig, xorg, alsaUtils }:
> +
> +let
> +  runtimeDeps = [ xorg.xsetroot ]
> +    ++ lib.optional (alsaUtils != null) alsaUtils;

As you can see in the ofborg failure you are missing an import to the lib attributeset:

```
undefined variable 'lib' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/applications/window-managers/dwm/dwm-status.nix:5:8
```
