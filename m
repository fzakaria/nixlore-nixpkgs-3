From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Thu, 31 May 2018 01:50:47 +0000
Message-ID: <41252.rc191970338@nixpkgs.nixlore.dev>
In-Reply-To: <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191970338
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,44 +1,47 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig ];
>  
>    buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg ]
> -    ++ optional guiSupport dbus_libs;
> +    ++ optional guiSupport dbus; # D(esktop)-Bus depends on GUI support
>  
> -  # Otherwise qm_gen.pri assumes lrelease-qt5, which does not exist.
> +  # HACK: 2018-05-31: Otherwise qm_gen.pri assumes lrelease-qt5, which does not exist.

Actually this is not a hack, since this is how we are supposed to configure the path to lrelease: https://github.com/qbittorrent/qBittorrent/commit/f4dc5c6809f59b07ee4d10893dfba177357d27a5
