From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: add Wayland support
Date: Tue, 26 Mar 2019 21:49:37 +0000
Message-ID: <58400.rc269330277@nixpkgs.nixlore.dev>
In-Reply-To: <58400.rc269326670@nixpkgs.nixlore.dev>
References: <58400@nixpkgs.nixlore.dev> <58400.rc269326670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58400#discussion_r269330277
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -153,7 +158,7 @@ in stdenv.mkDerivation rec {
>        which
>        pkgconfig gnumake
>        autoconf automake libtool # still needed for some components. Check if that is the case with 18.0
> -    ];
> +    ] ++ lib.optional useWayland [ wayland-protocols ];

As I understand it, `wayland-protocols` are just xml files that describes the different protocols used in Wayland. They are converted to code at build time (usually with `wayland-scanner` for C/C++ headers).
