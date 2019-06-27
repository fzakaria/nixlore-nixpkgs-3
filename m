From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix paths returned by qmake -query
Date: Thu, 27 Jun 2019 21:40:57 +0000
Message-ID: <57097.rc298381292@nixpkgs.nixlore.dev>
In-Reply-To: <57097.rc279163753@nixpkgs.nixlore.dev>
References: <57097@nixpkgs.nixlore.dev> <57097.rc279163753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57097#discussion_r298381292
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -376,6 +376,18 @@ stdenv.mkDerivation {
>        moveToOutput bin "$dev"
>      ''
> 
> +    # Fix paths returned by qmake -query
> +    + ''
> +      cat > $dev/bin/qt.conf <<EOF

> The `qt.conf` file should only really affect the binaries inside the derivations `bin` folder

Installing it into a user environment will cause it to be symlinked into another directory with (symlinks to) other programs. I'm concerned that this will break other Qt programs if `QCoreApplication::applicationDirPath` is based on `argv[0]`. I will check...
