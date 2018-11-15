From: "ptrhlm" <ptrhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.6-beta1, fixes #46599, fixes #45726
Date: Thu, 15 Nov 2018 22:22:35 +0000
Message-ID: <50379.rc234030526@nixpkgs.nixlore.dev>
In-Reply-To: <50379.rc233868593@nixpkgs.nixlore.dev>
References: <50379@nixpkgs.nixlore.dev> <50379.rc233868593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50379#discussion_r234030526
X-GitHub-Login: ptrhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -38,25 +46,25 @@ in buildPythonApplication rec {
> [...]
>  
>      checkInputs = [ pytest glibcLocales nose ];
>  
>      buildInputs = [ lame mplayer libpulseaudio  ];
>  
> +    makeWrapperArgs = [
> +        ''--prefix PATH ':' "${lame}/bin:${mplayer}/bin"''
> +        ''--prefix QT_PLUGIN_PATH : "${qt5.qtbase.bin}/lib/qt-5.${lib.versions.minor qt5.qtbase.version}/plugins"''

I set the plugin path, because Anki required older version of Qt, but it is no longer needed if I update to version 2.1.6-beta1.
