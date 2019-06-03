From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Mon, 03 Jun 2019 15:34:07 +0000
Message-ID: <62608.rc289905861@nixpkgs.nixlore.dev>
In-Reply-To: <62608.rc289873808@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.rc289873808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r289905861
X-GitHub-Login: alexarice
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

I think this is essentially option 1 from #60434 though I don't see the reason for both adding swaybg to extraPackages and modifying the path for sway. Doesn't this do the same thing twice
