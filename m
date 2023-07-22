From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Sat, 22 Jul 2023 19:56:24 +0000
Message-ID: <25526.c1646660254@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-1646660254
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @vcunat, we have a [keymap test](https://github.com/NixOS/nixpkgs/blob/4fe0dfd1ea244116d4b08b7e67fd61e718bf1ccf/nixos/tests/keymap.nix) for this, which used to test `services.xserver.layout = "dvorak";` but it was changed in 513143fe4ef0734483640945250b39d1732f7298 to use `layout = "us"; xkbVariant = "dvorak";`. I also reviewed that change but apparently didn't notice [the change](https://github.com/NixOS/nixpkgs/commit/513143fe4ef0734483640945250b39d1732f7298#diff-cdbad7bca2f5f739c8a8d3058f51db1f20596845a907817eed240e113015b387R148-R150) away from just `layout = "dvorak"` to `xkbVariant = "dvorak"`.

Nevertheless, I've bisected the commits you mentioned:

```sh-session
$ git bisect start 9ca785644d067445a4aa749902b29ccef61f7476 c16abd6c722be95d53eef2bdd62cef5ecabd240a
$ git bisect run sh -c 'nix-store -r "$(nix-store -qR $(nix-instantiate -E '\''(import ./nixos { configuration.services.xserver.enable = true; configuration.services.xserver.layout = "dvorak"; }).vm'\'') | grep xkb-validated.drv)"'
```

The result is 5a450bdd9f3d5f79b5a95c5c0905509516bd7ab7, which indicates that it was something that was changed upstream. Indeed the upstream commit that removed the alias seems to be [470ad2cd8fea84d7210377161d86b31999bb5ea6](https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/commit/470ad2cd8fea84d7210377161d86b31999bb5ea6).

So in summary: It should have been `layout = "us"; xkbVariant = "dvorak";` in the first place and now that upstream has even deleted those old aliases they shouldn't be used anymore. Since on our end we validate the XKB options using the upstream database, the error you're getting is valid and not a bug on our end.

We could however add such an alias on the NixOS option level, but I'm not so sure this is a good idea to add old baggage from `xkeyboard-config` on our end.

**Addendum:** Also see the message of commit [ee581464a3869fe7304aa61ad55efe8ebcbce693](https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/commit/ee581464a3869fe7304aa61ad55efe8ebcbce693), which gives the following reason:

> They are incomplete because, for example, `setxkbmap dvorak it` will give you the American Dvorak layout, not the Italian one.  They are faulty because, for example, `setxkbmap dvorak ca` fails (because the rules expect the layout to be called `dvorak`, not `fr-dvorak`).
>
> These rules may have been useful during a transition period of a few years, but now they are just anomalies that distract from the basic format of `setxkbmap country-code variant-name`.
