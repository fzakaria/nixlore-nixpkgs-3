From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: add optional gtk3 support
Date: Wed, 08 May 2019 22:59:08 +0000
Message-ID: <61161.rc282280077@nixpkgs.nixlore.dev>
In-Reply-To: <61161.patch.75886e3b4756@nixpkgs.nixlore.dev>
References: <61161@nixpkgs.nixlore.dev> <61161.patch.75886e3b4756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61161#discussion_r282280077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
> @@ -36,7 +40,8 @@ with luaPackages; stdenv.mkDerivation rec {
>                    xorg.libXau xorg.libXdmcp xorg.libxcb xorg.libxshmfence
>                    xorg.xcbutil xorg.xcbutilimage xorg.xcbutilkeysyms
>                    xorg.xcbutilrenderutil xorg.xcbutilwm libxkbcommon
> -                  xcbutilxrm ];
> +                  xcbutilxrm ]
> +                  ++ stdenv.lib.optionals gtk3Support [ gtk3 atk ];

`atk` is propagated by `gtk3`, so it should not be necessary to include it here.
