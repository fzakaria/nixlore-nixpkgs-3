From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:37:34 +0000
Message-ID: <42409.rc197603423@nixpkgs.nixlore.dev>
In-Reply-To: <42409.rc197603273@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev> <42409.rc197603273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#discussion_r197603423
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtorrent-rasterbar/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/default.nix
> @@ -32,12 +38,8 @@ patches = [
> [...]
>  
> -  enableParallelBuilding = true;
> -
> -  doCheck = false; # fails to link
> -
>    meta = with stdenv.lib; {
> -    homepage = http://www.rasterbar.com/products/libtorrent/;
> +    homepage = "http://www.rasterbar.com/products/libtorrent";

It seems this url was dead before this change was made
