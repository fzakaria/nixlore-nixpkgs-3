From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: Enable tests
Date: Mon, 13 Nov 2017 08:30:21 +0000
Message-ID: <31582.rc150471224@nixpkgs.nixlore.dev>
In-Reply-To: <31582.patch.78280ebcf8ab@nixpkgs.nixlore.dev>
References: <31582@nixpkgs.nixlore.dev> <31582.patch.78280ebcf8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31582#discussion_r150471224
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -31,9 +32,9 @@ stdenv.mkDerivation rec {
>      pythonPath = [ pyqt4 sqlalchemy pyaudio beautifulsoup httplib2 ]
>                ++ lib.optional plotsSupport matplotlib;
>  
> -    buildInputs = [ python wrapPython lame mplayer libpulseaudio ];
> +    buildInputs = [ python wrapPython lame mplayer libpulseaudio pytest glibcLocales nose ];
>  
> -    phases = [ "unpackPhase" "patchPhase" "installPhase" ];
> +    phases = [ "unpackPhase" "patchPhase" "testPhase" "installPhase" ];

if `fixupPhase` does not do any harm here, please remove the explicit phases selection here.
