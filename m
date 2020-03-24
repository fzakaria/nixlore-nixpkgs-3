From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 24 Mar 2020 14:42:10 +0000
Message-ID: <82264.rc397205809@nixpkgs.nixlore.dev>
In-Reply-To: <82264.patch.5d0b9ae82f36@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev> <82264.patch.5d0b9ae82f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#discussion_r397205809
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

I do not really like the bash shell parameter expansion as I can never remember which combination of symbols does what and it is hard to search for. Using the `if` statement is clearer IMO:

```suggestion
    # By default, we use plain build type. You can override it using mesonBuildType
    # variable or disable passing the flag by setting the variable to empty string.
    mesonBuildType="${mesonBuildType-plain}"
    if [[ -n $mesonBuildType ]]; then
        mesonFlags="--buildtype=${mesonBuildType} $mesonFlags"
    fi
    
    mesonFlags="${crossMesonFlags+$crossMesonFlags }$mesonFlags"
```

The suggestion also removes the ineffectual `@Q` (we should really switch to using an array for all the flags) and adds an explanation comment since the empty string behaviour is easy to miss.
