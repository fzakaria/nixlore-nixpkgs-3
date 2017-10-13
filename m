From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] profanity: enable python and gpg support, parallel builds and enforcement of enabled features
Date: Fri, 13 Oct 2017 11:31:34 +0000
Message-ID: <30366.rc144529587@nixpkgs.nixlore.dev>
In-Reply-To: <30366.patch.e4cf6635abe7@nixpkgs.nixlore.dev>
References: <30366@nixpkgs.nixlore.dev> <30366.patch.e4cf6635abe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30366#discussion_r144529587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
> @@ -21,13 +25,25 @@ stdenv.mkDerivation rec {
> [...]
>      readline libuuid libmesode
>      glib openssl expat ncurses libotr curl
>    ] ++ optionals autoAwaySupport [ libXScrnSaver libX11 ]
>      ++ optionals notifySupport   [ libnotify gdk_pixbuf ]
> -    ++ optionals traySupport     [ gnome2.gtk ];
> +    ++ optionals traySupport     [ gnome2.gtk ]
> +    ++ optionals gpgSupport      [ gpgme ]
> +    ++ optionals pythonSupport   [ python ];

What python version is preferred here? Archlinux builds against python3.
