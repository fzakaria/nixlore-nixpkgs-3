From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox, franz: make menu item
Date: Wed, 12 Oct 2016 07:17:14 +0000
Message-ID: <19447.rc82947942@nixpkgs.nixlore.dev>
In-Reply-To: <19447.rc82947472@nixpkgs.nixlore.dev>
References: <19447@nixpkgs.nixlore.dev> <19447.rc82947472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19447#discussion_r82947942
X-GitHub-Login: ghost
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

@Mic92 I was inspired by
https://github.com/NixOS/nixpkgs/blob/354fd3728952c229fee4f2924737c601d7ab4725/pkgs/games/orthorobot/default.nix#L15
https://github.com/NixOS/nixpkgs/blob/354fd3728952c229fee4f2924737c601d7ab4725/pkgs/games/orthorobot/default.nix#L52
In this case path to icon in desktop file will be path to downloaded icon in nix store. Or this is not a good way to do things?
