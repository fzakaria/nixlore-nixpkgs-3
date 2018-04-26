From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:38:51 +0000
Message-ID: <39534.rc184357806@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184356637@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184356637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184357806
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

But intentional one, see https://git.gnome.org/browse/tracker-miners/commit/?id=b830fdf96a97e6f37a25a4bb58106748c585d8e3.
