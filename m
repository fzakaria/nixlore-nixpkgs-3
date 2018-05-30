From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 20:31:14 +0000
Message-ID: <41252.rc191912621@nixpkgs.nixlore.dev>
In-Reply-To: <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191912621
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,44 +1,45 @@
> [...]
>  
> -  nativeBuildInputs = [ pkgconfig which ];
> +  nativeBuildInputs = [ pkgconfig ];
>  
> -  buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg ]
> -    ++ optional guiSupport dbus_libs;
> +  buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg
> +    (if guiSupport then [ dbus_libs ] else [ ]) # D(esktop)-Bus depends on GUI support

Please don't nest arrays in `buildInputs`. The old `buildInputs` are correct (and `with stdenv.lib` at the top is ok; alternatively you can add `lib` argument and write `lib.optional`).
