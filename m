From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:47:06 +0000
Message-ID: <39534.rc184359689@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184356637@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184356637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184359689
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -51,11 +86,33 @@ in stdenv.mkDerivation rec {
>      };
>    };
>  
> +  postPatch = ''
> +    # audio/flac is the proper MIME type for FLAC audio (fixes GNOME Music):
> +    substituteInPlace src/tracker-extract/10-flac.rule --replace audio/x-flac audio/flac

This doesn't make any sense :-) libflac extractor does work, and this commit deliberately breaks it. Would make more sense to put it behind a switch.
