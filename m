From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:49:09 +0000
Message-ID: <39534.rc184360282@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184356637@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184356637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184360282
X-GitHub-Login: jtojnar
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

Well, GStreamer extractor is supposed to work better according to the commit. If we manage to fix the bug, that is.
