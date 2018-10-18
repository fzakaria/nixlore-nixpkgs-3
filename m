From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Thu, 18 Oct 2018 22:19:20 +0000
Message-ID: <46304.rc226483960@nixpkgs.nixlore.dev>
In-Reply-To: <46304.patch.3902b3f4e7f7@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev> <46304.patch.3902b3f4e7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#discussion_r226483960
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
>      [ libgpgerror glib libassuan pth ]
>      ++ lib.optional (qtbase != null) qtbase;
>  
> -  nativeBuildInputs = [ file pkgconfig gnupg autoreconfHook git texinfo ]
> -  ++ lib.optionals withPython [ python swig2 which ];
> +  nativeBuildInputs = [ file pkgconfig gnupg autoreconfHook git texinfo ncurses ]

Can you move `ncurses` to the next line (only add it for Python support) or is there a reason to always add it (I couldn't find a dependency on `ncurses` in the source code)?
