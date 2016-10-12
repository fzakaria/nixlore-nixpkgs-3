From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox, franz: make menu item
Date: Wed, 12 Oct 2016 08:40:49 +0000
Message-ID: <19447.rc82959360@nixpkgs.nixlore.dev>
In-Reply-To: <19447.rc82947472@nixpkgs.nixlore.dev>
References: <19447@nixpkgs.nixlore.dev> <19447.rc82947472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19447#discussion_r82959360
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -32,6 +48,9 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin $out/share/rambox
>      cp -r * $out/share/rambox
>      ln -s $out/share/rambox/Rambox $out/bin
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications

Did not saw/know this. Your approach is correct.
