From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gradle2nix: init
Date: Fri, 17 Jan 2020 09:04:08 +0000
Message-ID: <77422.rc367830136@nixpkgs.nixlore.dev>
In-Reply-To: <77422.rc367825328@nixpkgs.nixlore.dev>
References: <77422@nixpkgs.nixlore.dev> <77422.rc367825328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77422#discussion_r367830136
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/default.nix b/pkgs/games/shattered-pixel-dungeon/default.nix
> @@ -20,50 +11,30 @@ let
> [...]
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = "$out/bin/shattered-pixel-dungeon";
> +    icon = "shattered-pixel-dungeon";
> +    comment = meta.description;
> +    desktopName = "Shattered Pixel Dungeon";
> +    genericName = "Dungeon Game";
> +    mimeType = "application/java;application/java-vm;application/java-archive";

Actually the mimeType property is for mime types the application can _handle_: https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#mime-types

So this line should be removed.
