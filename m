From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: init at 20180104
Date: Sun, 20 May 2018 03:17:12 +0000
Message-ID: <38878.rc189450088@nixpkgs.nixlore.dev>
In-Reply-To: <38878.rc183223227@nixpkgs.nixlore.dev>
References: <38878@nixpkgs.nixlore.dev> <38878.rc183223227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38878#discussion_r189450088
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "steamcmd-${version}";
> +  version = "20180104"; # According to steamcmd_linux.tar.gz mtime
> +
> +  src = fetchurl {
> +    url = https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz;

[AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=steamcmd) does not have a versioned URL available.
