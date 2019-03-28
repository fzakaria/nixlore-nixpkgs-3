From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Thu, 28 Mar 2019 00:30:39 +0000
Message-ID: <56199.rc269821022@nixpkgs.nixlore.dev>
In-Reply-To: <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r269821022
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -90,59 +91,76 @@ let self = stdenv.mkDerivation {
> [...]
> -  ] ++ optional stdenv.isLinux libdrm
> -    ++ optionals stdenv.isDarwin [ OpenGL Xplugin ];
> +  mesonFlags = [
> +    "--sysconfdir=/etc"
> +
> +    # Don't build in debug mode
> +    # https://gitlab.freedesktop.org/mesa/mesa/blob/master/docs/meson.html#L327
> +    "-Db_ndebug=true"

Oops, guess this isn't really needed at the moment. Though in the future [1] it might.

[1] https://github.com/NixOS/nixpkgs/issues/58310
