From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 12:35:30 +0000
Message-ID: <62608.rc290272688@nixpkgs.nixlore.dev>
In-Reply-To: <62608.rc289873808@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.rc289873808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r290272688
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -34,7 +27,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      wayland libxkbcommon pcre json_c dbus libevdev
>      pango cairo libinput libcap pam gdk_pixbuf
> -    wlroots wayland-protocols
> +    wlroots wayland-protocols swaybg

A quick solution for the meantime could be to patch Sway with another default for `swaybg`.

I.e. use `"${swaybg}/bin/swaybg` here:
https://github.com/swaywm/sway/blob/1.1.1/sway/config.c#L286

That would work with both Nix and NixOS and we could get away without changing the module for now, until we find a proper solution (there are also other packages like `swaylock`, `swayidle`, ... that should be handled in the same way as `swaybg` IMO).

**Edit**: If we could use something like `propagatedBuildInputs` for this, that would actually be even better...
