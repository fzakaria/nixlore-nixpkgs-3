From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pulseaudio: build with meson
Date: Mon, 09 Sep 2019 11:45:58 +0000
Message-ID: <68313.rc322197593@nixpkgs.nixlore.dev>
In-Reply-To: <68313.patch.df0397954843@nixpkgs.nixlore.dev>
References: <68313@nixpkgs.nixlore.dev> <68313.patch.df0397954843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68313#discussion_r322197593
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -114,38 +163,32 @@ stdenv.mkDerivation rec {
> [...]
> +  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework CoreServices -framework Cocoa -framework AudioUnit";
>  
>    postInstall = lib.optionalString libOnly ''
>      rm -rf $out/{bin,share,etc,lib/{pulse-*,systemd}}
> -    sed 's|-lltdl|-L${libtool.lib}/lib -lltdl|' -i $out/lib/pulseaudio/libpulsecore-${version}.la
> -  ''
> -    + ''moveToOutput lib/cmake "$dev" '';
> +    moveToOutput lib/cmake "$dev"

Should not this also be done when `!libOnly`?
