From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 16 Jun 2020 20:17:23 +0000
Message-ID: <82264.rc441116281@nixpkgs.nixlore.dev>
In-Reply-To: <82264.rc397205809@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev> <82264.rc397205809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#discussion_r441116281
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

@jtojnar What makes you think the `@Q` is ineffectual?  I think it is required to make `mesonBuildType` values containing spaces work properly (admittedly it happens there are no valid such, but at least it will make the error behaviour a little less confusing).
Indeed it would ideally be an array, but I'm not keen on changing that interface in this PR about removing a flag.

On the use of parameter expansion features — I think it's quite idiomatic bash, but at any rate I'd rather follow the existing style rather than refactoring (and this refactor uses the `-` and `+` parameter expansion forms anyway).
