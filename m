From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: add manual output
Date: Tue, 29 Jan 2019 20:17:01 +0000
Message-ID: <53872.rc252000431@nixpkgs.nixlore.dev>
In-Reply-To: <53872.patch.14572e2a8c7a@nixpkgs.nixlore.dev>
References: <53872@nixpkgs.nixlore.dev> <53872.patch.14572e2a8c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53872#discussion_r252000431
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -103,16 +152,23 @@ buildPythonApplication rec {
> [...]
>        cp -v anki.{png,xpm} $out/share/pixmaps/
>        cp -rv locale $out/share/
>        cp -rv anki aqt web $pp/
>  
>        wrapPythonPrograms
> +
> +      # copy the manual into $doc
> +      cp -r ${manual}/share/doc/anki/html $doc/share/doc/anki

I would just symlink.
