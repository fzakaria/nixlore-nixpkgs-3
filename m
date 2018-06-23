From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:39:44 +0000
Message-ID: <42409.rc197603449@nixpkgs.nixlore.dev>
In-Reply-To: <42409.patch.10c4d7d05ee9@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev> <42409.patch.10c4d7d05ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#discussion_r197603449
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtorrent-rasterbar/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/default.nix
> @@ -1,26 +1,32 @@
> [...]
>  
> -  src =
> -    let formattedVersion = lib.replaceChars ["."] ["_"] version;
> -    in fetchurl {
> -      url = "https://github.com/arvidn/libtorrent/archive/libtorrent-${formattedVersion}.tar.gz";
> -      sha256 = "0vbw7wcw8x9787rq5fwaibpvvspm3237l8ahbf20gjpzxhn4yfwc";
> -    };
> +  src = fetchFromGitHub {

Thanks for changing this to `fetchFromGitHub`
It was very ugly before.
