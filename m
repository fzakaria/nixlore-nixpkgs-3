From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: qt5 development tools are not found
Date: Fri, 23 Sep 2016 12:12:06 +0000
Message-ID: <18871.rc80232310@nixpkgs.nixlore.dev>
In-Reply-To: <18871.rc80229866@nixpkgs.nixlore.dev>
References: <18871@nixpkgs.nixlore.dev> <18871.rc80229866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18871#discussion_r80232310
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

@dezgeg Let me see if I understand: `qt5.qtbase`  is a list with more than one element; when it is written explicitly inside the `buildInputs` list it confuses `mkDerivation` and only the first element is used and the other ones are dropped; so it has to be appended to `buildInputs` and then no element is dropped. Is that right?
