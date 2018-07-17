From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Tue, 17 Jul 2018 10:37:39 +0000
Message-ID: <43612.rc202973428@nixpkgs.nixlore.dev>
In-Reply-To: <43612.rc202723809@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev> <43612.rc202723809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#discussion_r202973428
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -192,7 +194,19 @@ in stdenv.mkDerivation rec {
> [...]
>        --set MPV "$out/bin/mpv"
> -  '';
> +
> +  '' + optionalString stdenv.isDarwin (''
> +    mkdir -p $out/Applications
> +    cp -r build/mpv.app $out/Applications
> +    wrapProgram $out/Applications/mpv.app/Contents/MacOS/mpv \
> +      --add-flags "--scripts=${concatStringsSep "," scripts}" \

I tested this and mpv.app just quits whenever I try to open it, I don't know too much about macOS so I didn't manage to find any error messages related to this. The only method I know of was checking Console.app, but that doesn't show anything related.

At the very least I could move all the wrapProgram flags into a variable to avoid duplication that way.
