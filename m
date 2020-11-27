From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: init at 1.4
Date: Fri, 27 Nov 2020 23:14:51 +0000
Message-ID: <67779.rc531805251@nixpkgs.nixlore.dev>
In-Reply-To: <67779.patch.5c92aa620096@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev> <67779.patch.5c92aa620096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779#discussion_r531805251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamemode/default.nix b/pkgs/games/gamemode/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, meson, ninja, fetchFromGitHub, systemd, pkgconfig, dbus }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gamemode";
> +  version = "1.4";
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ];
```
