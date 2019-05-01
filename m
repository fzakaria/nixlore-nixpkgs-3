From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Wed, 01 May 2019 17:10:40 +0000
Message-ID: <54398.rc280140224@nixpkgs.nixlore.dev>
In-Reply-To: <54398.patch.8d495e04c886@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev> <54398.patch.8d495e04c886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#discussion_r280140224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -22,28 +27,55 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # On Darwin, we currently use autoconf, on all other systems Meson
> +  # TODO Switch to Meson on Darwin as well
> +
>    # TODO How to pass these to Meson?
> -  configureFlags = [
> +  configureFlags = lib.optionals stdenv.isDarwin [
>      "--enable-x11=${if enableX11 then "yes" else "no"}"

These seem to be the equivalent of `gl_winsys` option (guessing based on presence of `dispmanx`):

https://gitlab.freedesktop.org/gstreamer/gst-plugins-base/blob/3e460766e865a240834fddad3bccc787a36b4c8a/m4/gst-gl.m4
