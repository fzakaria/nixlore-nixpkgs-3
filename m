From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Sat, 14 Apr 2018 11:32:25 +0000
Message-ID: <38930.rc181549916@nixpkgs.nixlore.dev>
In-Reply-To: <38930.rc181549219@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev> <38930.rc181549219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#discussion_r181549916
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
>      ++ optionals numaSupport [ numactl ]
>      ++ optionals pulseSupport [ libpulseaudio ]
>      ++ optionals sdlSupport [ SDL2 ]
> +    ++ optionals gtkSupport [ gtk3 gettext gnome3.vte-ng ]

Thanks.  Changed to standard `vte`,  doesn't seem to make a difference.
