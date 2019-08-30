From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: init at 1.4
Date: Fri, 30 Aug 2019 17:48:11 +0000
Message-ID: <67779.rc319615381@nixpkgs.nixlore.dev>
In-Reply-To: <67779.rc319600343@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev> <67779.rc319600343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779#discussion_r319615381
X-GitHub-Login: jonringer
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

systemd is needed at runtime, not sure about dbus, that might be able to go into native as well
```
$ ldd ./results/gamemode/bin/gamemoded
        linux-vdso.so.1 (0x00007fffd2ff1000)
        libsystemd.so.0 => /nix/store/qj5mxxzcwksccq69zlq9n49d8j4nvpj4-systemd-242-lib/lib/libsystemd.so.0 (0x00007ff578f9c000)
```
