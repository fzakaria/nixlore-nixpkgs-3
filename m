From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Another batch of Python 2 removals
Date: Sat, 14 Dec 2019 23:55:43 +0000
Message-ID: <75668.rc357944900@nixpkgs.nixlore.dev>
In-Reply-To: <75668@nixpkgs.nixlore.dev>
References: <75668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668#discussion_r357944900
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -1430,15 +1430,15 @@ lib.makeScope newScope (self: with self; {
> [...]
>        url = https://xcb.freedesktop.org/dist/xcb-proto-1.13.tar.bz2;
>        sha256 = "1qdxw9syhbvswiqj5dvj278lrmfhs81apzmvx6205s4vcqg7563v";
>      };
>      hardeningDisable = [ "bindnow" "relro" ];
> -    nativeBuildInputs = [ pkgconfig python ];
> +    nativeBuildInputs = [ pkgconfig python3 ];
>      buildInputs = [ ];
>      meta.platforms = stdenv.lib.platforms.unix;

this belongs in overrides.nix
