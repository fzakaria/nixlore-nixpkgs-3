From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: mark some broken stuff as broken (WIP)
Date: Mon, 07 Oct 2019 15:38:23 +0000
Message-ID: <70643.rc332091322@nixpkgs.nixlore.dev>
In-Reply-To: <70643.patch.9a2876aa38ea@nixpkgs.nixlore.dev>
References: <70643@nixpkgs.nixlore.dev> <70643.patch.9a2876aa38ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70643#discussion_r332091322
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -2130,6 +2130,7 @@ lib.makeScope newScope (self: with self; {
>      nativeBuildInputs = [ pkgconfig ];
>      buildInputs = [ xorgproto libpciaccess xorgserver ];
>      meta.platforms = stdenv.lib.platforms.unix;
> +    meta.broken = true;

this is also generated, so any manual changes should go in `overrides.nix`.
