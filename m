From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deluge: 1.3.15 -> 2.0.3 [WIP]
Date: Sat, 31 Aug 2019 11:43:29 +0000
Message-ID: <67264.rc319721280@nixpkgs.nixlore.dev>
In-Reply-To: <67264.patch.58a0d84f9130@nixpkgs.nixlore.dev>
References: <67264@nixpkgs.nixlore.dev> <67264.patch.58a0d84f9130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67264#discussion_r319721280
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
> @@ -1,39 +1,47 @@
> [...]
> +  '';
> +
> +  buildInputs = lib.optionals withGui [ gobject-introspection gtk3 libnotify librsvg ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    dbus-python geoip2 pillow rencode setproctitle six
> +    twisted Mako chardet pyxdg pyopenssl service-identity
> +    (libtorrentRasterbar.override { inherit (python3Packages) python; }).python

Why is this done. `libtorrentRasterbar` exists in `python-packages.nix` and should be build for your interpreter already.
