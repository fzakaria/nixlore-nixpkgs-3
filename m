From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: wrap QT application to fix xcb plugin abort
Date: Mon, 29 Jul 2019 22:33:57 +0000
Message-ID: <65559.rc308465485@nixpkgs.nixlore.dev>
In-Reply-To: <65559.patch.c54792487865@nixpkgs.nixlore.dev>
References: <65559@nixpkgs.nixlore.dev> <65559.patch.c54792487865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65559#discussion_r308465485
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -20,7 +20,7 @@
>  , pkgconfig
>  , vlc
>  , mbedtls
> -
> +, wrapQtAppsHook

Turns out we probably want to use `mkDerivation` from the qt5 set, instead of manually handling the wrapping. See the other comment about that.

(I need a comment to ask for changes :/)
