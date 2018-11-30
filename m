From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Fri, 30 Nov 2018 21:40:26 +0000
Message-ID: <48438.rc238010609@nixpkgs.nixlore.dev>
In-Reply-To: <48438.patch.607aefd9721f@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev> <48438.patch.607aefd9721f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#discussion_r238010609
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -30,27 +33,21 @@ stdenv.mkDerivation rec {
> [...]
> -  configureFlags = [
> -    "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
> -    "--enable-introspection"
> -    "--enable-gtk-doc"
> -    "--enable-demo-agent=${if withDemoAgent then "yes" else "no"}"
> +  mesonFlags = [
> +    "-Dsystemd-system-unit-dir=${placeholder "out"}/etc/systemd/system"
> +    "-Ddemo-agent=${if withDemoAgent then "true" else "false"}"

This is default true now IIRC. It should be fine if I drop this completely(and the option)?
I wasn't sure because we were defaulting to false for some reason.
