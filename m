From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 12:15:11 +0000
Message-ID: <62608.rc290265172@nixpkgs.nixlore.dev>
In-Reply-To: <62608.patch.e7be5691bab4@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.patch.e7be5691bab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r290265172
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

Was there any reason to add `swaybg` to `buildInputs`? I haven't checked this for 1.1 but it wasn't required for 1.1-rc3 and doesn't make a difference.
