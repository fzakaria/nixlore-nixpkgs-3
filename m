From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.6-beta1, fixes #46599, fixes #45726
Date: Thu, 15 Nov 2018 14:42:22 +0000
Message-ID: <50379.rc233868593@nixpkgs.nixlore.dev>
In-Reply-To: <50379.patch.a30e30432da9@nixpkgs.nixlore.dev>
References: <50379@nixpkgs.nixlore.dev> <50379.patch.a30e30432da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50379#discussion_r233868593
X-GitHub-Login: Mic92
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

Usually this should come from the profile. I don't know what happens if it loads some plugins from here and then the rest from the profile.
