From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix paths returned by qmake -query
Date: Thu, 27 Jun 2019 21:48:18 +0000
Message-ID: <57097.rc298383377@nixpkgs.nixlore.dev>
In-Reply-To: <57097.rc279163753@nixpkgs.nixlore.dev>
References: <57097@nixpkgs.nixlore.dev> <57097.rc279163753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57097#discussion_r298383377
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

It looks like `QCoreApplication::applicationDirPath` [gets the program filename from `/proc`](https://code.qt.io/cgit/qt/qtbase.git/tree/src/corelib/kernel/qcoreapplication.cpp#n2269), which is fine, but it does fall back to `argv[0]`. So, I think this change should be fine.
