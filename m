From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Tue, 15 Oct 2019 20:42:40 +0000
Message-ID: <67806.rc335167054@nixpkgs.nixlore.dev>
In-Reply-To: <67806.patch.4af7f6321e54@nixpkgs.nixlore.dev>
References: <67806@nixpkgs.nixlore.dev> <67806.patch.4af7f6321e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806#discussion_r335167054
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
> @@ -38,11 +37,14 @@ stdenv.mkDerivation rec {
> [...]
> +  dontWrapQtApps = true;
>  
>    postInstall = ''
>      ln -sf \
>        ${dejavu_fonts}/share/fonts/truetype/DejaVuSansMono.ttf \
>        $out/share/games/arx/misc/dejavusansmono.ttf
> +  '' + optionalString withCrashReporter ''
> +    wrapQtApp "$out/libexec/arxcrashreporter"

Binaries in `libexec` should be automatically wrapped.
Is this a script?
