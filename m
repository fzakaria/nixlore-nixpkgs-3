From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sun, 18 Aug 2019 01:59:19 +0000
Message-ID: <66796.rc314965473@nixpkgs.nixlore.dev>
In-Reply-To: <66796.patch.39028ee8a760@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev> <66796.patch.39028ee8a760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#discussion_r314965473
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -158,6 +161,9 @@ buildPythonApplication rec {
>        cp -rv anki aqt web $pp/
>  
>        wrapPythonPrograms
> +      for program in $out/bin/*; do

Why do we have to do `wrapPythonPrograms` in `buildPythonApplication`? I thought that'd happen automatically.

Also by doing this we get two wrappers, maybe give `makeWrapperArgs` `"\${qtWrapperArgs[@]}"`?
