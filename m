From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: fix icons
Date: Sat, 19 Oct 2019 13:11:35 +0000
Message-ID: <71255.rc336736818@nixpkgs.nixlore.dev>
In-Reply-To: <71255.patch.0b424ec3cf56@nixpkgs.nixlore.dev>
References: <71255@nixpkgs.nixlore.dev> <71255.patch.0b424ec3cf56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71255#discussion_r336736818
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -379,7 +379,11 @@ stdenv.mkDerivation rec {
>      cp $desktopItem/share/applications"/"* $out/share/applications
>      sed -i $out/share/applications/torbrowser.desktop \
>          -e "s,Exec=.*,Exec=$out/bin/tor-browser," \
> -        -e "s,Icon=.*,Icon=web-browser,"
> +        -e "s,Icon=.*,Icon=tor-browser,"
> +    for i in 16 32 48 64 128; do
> +      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps/
> +      ln -s $out/share/tor-browser/browser/chrome/icons/default/default$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/tor-browser.png

Why symlink is needed, can't you just copy/move instead?
