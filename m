From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox, franz: make menu item
Date: Tue, 11 Oct 2016 22:17:58 +0000
Message-ID: <19447.rc82901401@nixpkgs.nixlore.dev>
In-Reply-To: <19447.patch.053214c6d2ac@nixpkgs.nixlore.dev>
References: <19447@nixpkgs.nixlore.dev> <19447.patch.053214c6d2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19447#discussion_r82901401
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -32,6 +42,9 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin $out/share/rambox
>      cp -r * $out/share/rambox
>      ln -s $out/share/rambox/Rambox $out/bin
> +
> +    cp -r ${desktopItem}/share/applications $out/share
> +    install -Dm644 ${./rambox.png} $out/share/pixmaps/rambox.png

sorry, but we should not merge binary files into nixpkgs, because it slows down git, which is nasty for a project of this scale. You can fetch the icon also from here: https://raw.githubusercontent.com/saenzramiro/rambox/9e4444e6297dd35743b79fe23f8d451a104028d5/resources/Icon.png
