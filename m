From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 1.8.15 -> 1.9.3
Date: Fri, 10 Jan 2020 17:52:22 +0000
Message-ID: <77453.rc365355432@nixpkgs.nixlore.dev>
In-Reply-To: <77453.patch.1835ac1d791e@nixpkgs.nixlore.dev>
References: <77453@nixpkgs.nixlore.dev> <77453.patch.1835ac1d791e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77453#discussion_r365355432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -140,9 +109,10 @@ mkDerivation rec {
> [...]
>      install -Dm755 Telegram $out/bin/telegram-desktop
>  
> -    mkdir -p $out/share/applications $out/share/kde4/services
> +    mkdir -p $out/share/applications $out/share/kservices5 $out/share/metainfo
>      install -m444 "$src/lib/xdg/telegramdesktop.desktop" "$out/share/applications/telegram-desktop.desktop"
> -    sed "s,/usr/bin,$out/bin,g" $archPatches/tg.protocol > $out/share/kde4/services/tg.protocol
> +    install -m444 "$src/lib/xdg/tg.protocol" "$out/share/kservices5/tg.protocol"
> +    install -m644 "$src/lib/xdg/telegramdesktop.appdata.xml" "$out/share/metainfo/telegramdesktop.appdata.xml"

Do not use [legacy name](https://www.freedesktop.org/software/appstream/docs/chap-Metadata.html#spec-component-location):

```suggestion
    install -m644 "$src/lib/xdg/telegramdesktop.appdata.xml" "$out/share/metainfo/telegramdesktop.metainfo.xml"
```
