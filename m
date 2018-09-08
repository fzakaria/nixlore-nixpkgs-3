From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: fix build
Date: Sat, 08 Sep 2018 11:59:49 +0000
Message-ID: <46359.rc216128819@nixpkgs.nixlore.dev>
In-Reply-To: <46359.rc216128785@nixpkgs.nixlore.dev>
References: <46359@nixpkgs.nixlore.dev> <46359.rc216128785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46359#discussion_r216128819
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chessx/default.nix b/pkgs/games/chessx/default.nix
> @@ -1,36 +1,48 @@
> [...]
>    '';
>  
>    meta = with stdenv.lib; {
>      homepage = http://chessx.sourceforge.net/;
>      description = "ChessX allows you to browse and analyse chess games";
>      license = licenses.gpl2;
>      maintainers = [maintainers.luispedro];
> +    platform = platforms.linux;

ouch, good catch, thanks!
