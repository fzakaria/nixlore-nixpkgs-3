From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 16 Jun 2020 20:43:16 +0000
Message-ID: <82264.rc441130171@nixpkgs.nixlore.dev>
In-Reply-To: <82264.rc397205809@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev> <82264.rc397205809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#discussion_r441130171
X-GitHub-Login: jtojnar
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

Ineffectual referred to https://github.com/NixOS/nixpkgs/pull/82264#issuecomment-603274127 – `$mesonFlags` is [passed to meson](https://github.com/Twey/nixpkgs/blob/1a773610af63351a6bdf91c0427667b831c349f1/pkgs/development/tools/build-managers/meson/setup-hook.sh#L30) so `IFS` splitting occurs and quoting does not help.

Personally, I prefer slightly more verbose `if` expressions since they are much more understandable to people without deep Bash background (and the variable expansion forms are hardly googleable) but I am not categorically opposed to using those Bash features. But I definitely think using an empty string value is too obscure and would vote for `dontAddMesonBuildType` as mentioned [above](https://github.com/NixOS/nixpkgs/pull/82264/files#r397209274).
