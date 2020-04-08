From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-raster: 1.1.11 -> 1.2.5; qbittorrent: 4.2.1 -> 4.2.2
Date: Wed, 08 Apr 2020 16:30:57 +0000
Message-ID: <83414.rc405656368@nixpkgs.nixlore.dev>
In-Reply-To: <83414.patch.cc03fb4210c4@nixpkgs.nixlore.dev>
References: <83414@nixpkgs.nixlore.dev> <83414.patch.cc03fb4210c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83414#discussion_r405656368
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtorrent-rasterbar/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/default.nix
> @@ -17,13 +17,14 @@ in stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "arvidn";
>      repo = "libtorrent";
> -    rev = "libtorrent_${formattedVersion}";
> +    rev = "libtorrent-${formattedVersion}";
>      sha256 = "0nwdsv6d2gkdsh7l5a46g6cqx27xwh3msify5paf02l1qzjy4s5l";

You never actually updated the hash, so this is still using 1.1.11 from the binary cache.
