From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 13:12:41 +0000
Message-ID: <62608.rc290288152@nixpkgs.nixlore.dev>
In-Reply-To: <62608.rc289873808@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.rc289873808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r290288152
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

> What reasoning is there for patching sway when it already provides a way to pass in a program for the background?

We only modify the default value, which we can do in the source code, but we cannot modify the configuration files of existing users, if they've copied them to $HOME, etc.

> What reasoning is there for patching sway when it already provides a way to pass in a program for the background?

Update: But unfortunately something like this doesn't seem to exist (AFAIK).

I also forgot about `makeWrapper` so let's probably go with:
```
postInstall = ''
  wrapProgram $out/bin/sway --prefix PATH : "${swaybg}/bin"
'';
```
to avoid yet another patch for now.
