From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 17:42:31 +0000
Message-ID: <47023.rc219256216@nixpkgs.nixlore.dev>
In-Reply-To: <47023.patch.6776bc76783c@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev> <47023.patch.6776bc76783c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#discussion_r219256216
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
> @@ -64,12 +65,20 @@ in stdenv.mkDerivation rec {
> [...]
>        -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
>        -e 's,CFLAGS.*QtGui.*,CFLAGS += `pkg-config Qt5Gui --cflags`,' \
>        -e 's,CFLAGS+=-DCOMPRESS.*,CFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
>          -DCOMPRESS_EXTENSION=\\".gz\\",' \
>        -i sys/unix/hints/linux-qt4
> +    ''}
> +    ${lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    ${buildPackages.perl}/bin/perl -p \

Can you add a comment what you do here?
