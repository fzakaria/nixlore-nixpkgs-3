From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 24 Mar 2020 14:46:17 +0000
Message-ID: <82264.rc397209274@nixpkgs.nixlore.dev>
In-Reply-To: <82264.rc397205809@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev> <82264.rc397205809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#discussion_r397209274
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

Actually, having a special empty value might be confusing as well. I would prefer just using an explicit switch:

```suggestion
    if [[ -z "${dontAddMesonBuildType-}" ]]; then
        mesonFlags="--buildtype=${mesonBuildType:-plain} $mesonFlags"
    fi

    mesonFlags="${crossMesonFlags+$crossMesonFlags }$mesonFlags"
```
