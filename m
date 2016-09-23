From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: qt5 development tools are not found
Date: Fri, 23 Sep 2016 12:27:54 +0000
Message-ID: <18871.rc80234452@nixpkgs.nixlore.dev>
In-Reply-To: <18871.rc80229866@nixpkgs.nixlore.dev>
References: <18871@nixpkgs.nixlore.dev> <18871.rc80229866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18871#discussion_r80234452
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>      expat
>      file xdg_utils boost libebml zlib
>      libmatroska libogg libvorbis flac
> -    (optional withGUI qt5.qtbase)
> +    (optional withGUI qt5.qtbase.dev)
>    ];

@rnhmjoj It means that `optional withGUI qt5.qtbase` (when `withGUI` is true) is a list with one element. This one element is itself a list with many elements. When it appears explicitly inside `buildInputs` it confuses `mkDerivation` and because of that only the head of the inner list is taken into account. Right?

Otherwise how to explain that it works with `qt5.qtbase.dev` but not with `qt5.qtbase`?
