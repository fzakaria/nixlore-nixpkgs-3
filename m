From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 16 Jun 2020 22:55:57 +0000
Message-ID: <82264.rc441186953@nixpkgs.nixlore.dev>
In-Reply-To: <82264.rc397205809@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev> <82264.rc397205809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#discussion_r441186953
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -21,7 +21,9 @@ mesonConfigurePhase() {
>          -Dwrap_mode=${mesonWrapMode:-nodownload} \
>          $mesonFlags"
>  
> -    mesonFlags="${crossMesonFlags+$crossMesonFlags }--buildtype=${mesonBuildType:-plain} $mesonFlags"
> +    mesonBuildType="${mesonBuildType-plain}"
> +    mesonBuildTypeFlag="${mesonBuildType:+--buildtype=${mesonBuildType@Q} }"
> +    mesonFlags="${crossMesonFlags+$crossMesonFlags }$mesonBuildTypeFlag$mesonFlags"

I'm not super keen on the flag because it adds nonsensical cases where the `mesonBuildType` is set but also `dontAddMesonBuildType`.  Ideally I would have had the undefined case not set the build type, and let the user or `mkDerivation` decide when they want to override it, but I think that would change the behaviour of too many packages now, and I agree that the special empty string behaviour is perhaps a little surprising if not documented. 

I've accepted the suggestion: I've a mild bias towards preserving the status quo, but better safe than sorry on the readability aspect. :)
