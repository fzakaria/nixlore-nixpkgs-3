From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Wed, 16 Oct 2019 05:00:20 +0000
Message-ID: <67806.rc335278259@nixpkgs.nixlore.dev>
In-Reply-To: <67806.rc335167054@nixpkgs.nixlore.dev>
References: <67806@nixpkgs.nixlore.dev> <67806.rc335167054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806#discussion_r335278259
X-GitHub-Login: rnhmjoj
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

No, but I had to disable the wrapping by default since it was acting on other unrelated binaries: only the crash reporter is a Qt application.
