From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Thu, 31 May 2018 00:41:53 +0000
Message-ID: <41252.rc191962412@nixpkgs.nixlore.dev>
In-Reply-To: <41252.rc191941086@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.rc191941086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191962412
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,44 +1,46 @@
> [...]
>  
> -  nativeBuildInputs = [ pkgconfig which ];
> +  nativeBuildInputs = [ pkgconfig ];
>  
> -  buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg ]
> -    ++ optional guiSupport dbus_libs;
> +  buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg
> +  ] ++ (if guiSupport then [ dbus ] else []); # D(esktop)-Bus depends on GUI support

No. D-Bus features is additional option to the GUI build.
There are `--disable-qt-dbus` for Autotools and `DBUS={ON,OFF}` option for CMake, and that only for GUI build.

About `optional`s I agree.
