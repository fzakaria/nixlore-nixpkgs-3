From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nottetris2: init at 2.0
Date: Thu, 21 May 2020 23:11:21 +0000
Message-ID: <87028.rc428962889@nixpkgs.nixlore.dev>
In-Reply-To: <87028.rc428625524@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev> <87028.rc428625524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028#discussion_r428962889
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    makeWrapper ${love_0_7}/bin/love $out/bin/${pname} --add-flags $out/share/games/lovegames/${pname}.love
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +    chmod +x $out/bin/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "It's like Tetris, but it's not";
> +    platforms = platforms.linux;

Right now `love_0_7.meta.platforms` is `stenv.lib.platforms.linux`, so it would definitely work. It should most probably also work on darwin, should love2d get support for that, but I cannot test that.
