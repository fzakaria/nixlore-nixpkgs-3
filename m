From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Sat, 31 Mar 2018 10:22:11 +0000
Message-ID: <38168.rc178428739@nixpkgs.nixlore.dev>
In-Reply-To: <38168.patch.503f8efbcd27@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev> <38168.patch.503f8efbcd27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#discussion_r178428739
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/epoxy/default.nix b/pkgs/development/libraries/epoxy/default.nix
> @@ -25,10 +25,9 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # add libGL to rpath because libepoxy dlopen()s libEGL
> -  postFixup = optionalString stdenv.isLinux ''
> -    patchelf --set-rpath "${stdenv.lib.makeLibraryPath [ libGL ]}:$(patchelf --print-rpath $out/lib/libepoxy.so.0.0.0)" $out/lib/libepoxy.so.0.0.0
> -  '';
> +  patches = [ ./libgl-path.patch ];
> +
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optional stdenv.isLinux ''-DLIBGL_PATH="${getLib libGL}/lib"'';

Limiting to linux might not be necessary with your patch, I had to do that because patchelf fails on darwin.
Let's see if this builds on darwin.
