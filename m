From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 22:21:20 +0000
Message-ID: <41252.rc191941086@nixpkgs.nixlore.dev>
In-Reply-To: <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.patch.09f2d9b888bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191941086
X-GitHub-Login: orivej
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

This evaluates correctly.

The comment should be the other way around, "GUI support depends on dbus", but `assert guiSupport -> (dbus != null);` above says exactly this, so the comment is redundant.

Please understand that the old version,
```
buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg ]
  ++ optional guiSupport dbus;
```
is the most usual in Nixpkgs and it is more readable once you get accustomed. You may like the new version more now, but you will probably prefer the old version in the future, and in such cases as this essentially everyone writes `optional`. The way you've made `configureFlags` consistent is fine (although going in the other direction with `optionals (!guiSupport) [ "--disable-gui --enable-systemd" ] ++ optional (!webuiSupport) "--disable-webui"` is more conventional; this is a good example: https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/applications/networking/mailreaders/claws-mail/default.nix#L69), but the old `buildInputs` are perfect and can not be improved.
