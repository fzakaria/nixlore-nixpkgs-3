From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flameshot: Use Qt mkDerivation
Date: Thu, 01 Aug 2019 06:29:07 +0000
Message-ID: <65710.rc309540067@nixpkgs.nixlore.dev>
In-Reply-To: <65710.rc309538246@nixpkgs.nixlore.dev>
References: <65710@nixpkgs.nixlore.dev> <65710.rc309538246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65710#discussion_r309540067
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  # To use `flameshot gui`, you will also need to put flameshot in `services.dbus.packages`
>  # in configuration.nix so that the daemon gets launched properly:
>  #
>  #   services.dbus.packages = [ pkgs.flameshot ];
>  #   environment.systemPackages = [ pkgs.flameshot ];
> -stdenv.mkDerivation rec {
> +mkDerivation rec {
>    name = "flameshot-${version}";

How important is that change? I would like to avoid unrelated changes.
