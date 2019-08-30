From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: init at 1.4
Date: Fri, 30 Aug 2019 17:04:51 +0000
Message-ID: <67779.rc319600343@nixpkgs.nixlore.dev>
In-Reply-To: <67779.patch.5c92aa620096@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev> <67779.patch.5c92aa620096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779#discussion_r319600343
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamemode/default.nix b/pkgs/games/gamemode/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, meson, ninja, fetchFromGitHub, systemd, pkgconfig, dbus }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gamemode-${version}";
> +  version = "1.4";
> +
> +  buildInputs = [ meson ninja pkgconfig systemd dbus ];

`meson`, `ninja`, and `pkgconfig` should likely be `nativeBuildInputs`. I'm not sure about the other 2
