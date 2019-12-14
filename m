From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Another batch of Python 2 removals
Date: Sat, 14 Dec 2019 23:59:38 +0000
Message-ID: <75668.rc357945021@nixpkgs.nixlore.dev>
In-Reply-To: <75668@nixpkgs.nixlore.dev>
References: <75668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668#discussion_r357945021
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -1157,15 +1157,15 @@ lib.makeScope newScope (self: with self; {
> [...]
>      src = fetchurl {
>        url = https://xcb.freedesktop.org/dist/libxcb-1.13.1.tar.bz2;
>        sha256 = "1i27lvrcsygims1pddpl5c4qqs6z715lm12ax0n3vx0igapvg7x8";
>      };
>      hardeningDisable = [ "bindnow" "relro" ];
> -    nativeBuildInputs = [ pkgconfig python ];
> +    nativeBuildInputs = [ pkgconfig python3 ];
>      buildInputs = [ libxslt libpthreadstubs libXau xcbproto libXdmcp ];

also belongs in overrides.nix, perhaps the script that generates it could be adapted though.
