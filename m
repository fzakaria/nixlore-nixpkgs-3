From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Tue, 13 Feb 2018 11:31:44 +0000
Message-ID: <34167.c365240312@nixpkgs.nixlore.dev>
In-Reply-To: <34167@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#issuecomment-365240312
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, yeah other GTK 2 apps work for me. In my case `XMODIFIERS` has been set to `@xm=ibus` because I enabled I-Bus as the input method to be able to enter Hiragana, Katakana and Emoji characters.

Enabling an input method [sets `XMODIFIERS`](https://github.com/NixOS/nixpkgs/blob/9b080c35b66abc95c1ad5f0707c9039eb6dcf5d3/nixos/modules/i18n/input-method/ibus.nix#L64) and the modifier var is checked by the i18n xlib [`XSetLocaleModifiers`](https://github.com/mirror/libX11/blob/e835a9dcc3362b5e92893be756dd7ae361e64ced/src/xlibi18n/lcWrap.c#L74-L93) function which is an [important puzzle piece in managing `XOpenIM`'s default behaviour](https://github.com/mirror/libX11/blob/e835a9dcc3362b5e92893be756dd7ae361e64ced/man/XOpenIM.man#L141-L146).

Between input methods such as [fcitx](https://github.com/NixOS/nixpkgs/blob/9b080c35b66abc95c1ad5f0707c9039eb6dcf5d3/nixos/modules/i18n/input-method/fcitx.nix#L39), [ibus](https://github.com/NixOS/nixpkgs/blob/9b080c35b66abc95c1ad5f0707c9039eb6dcf5d3/nixos/modules/i18n/input-method/ibus.nix#L64), [nabi](https://github.com/NixOS/nixpkgs/blob/9b080c35b66abc95c1ad5f0707c9039eb6dcf5d3/nixos/modules/i18n/input-method/nabi.nix#L11) or [uim](https://github.com/NixOS/nixpkgs/blob/9b080c35b66abc95c1ad5f0707c9039eb6dcf5d3/nixos/modules/i18n/input-method/uim.nix#L30) and the method `XopenIM` I'm not exactly sure what the problem is. I see that `XopenIM` calls `_XOpenLC`[:book:](https://github.com/mirror/libX11/blob/0e45f64766c0557c8e99a979c70ca6f55664dae7/specs/i18n/framework/framework.xml#L275-L303) [:octocat:](https://github.com/mirror/libX11/blob/e835a9dcc3362b5e92893be756dd7ae361e64ced/src/xlibi18n/lcWrap.c#L244-L319) which I figure then bumps into an invalid locale loader or a situation where all locale loaders failed to load an locale.

Several threads online proposed the `unset XMODIFIERS` as a quick-fix, there is even another nixpkgs package that does that (some Steam game, I believe) so there is a precedent for this approach.

It probably won't win the pageant but it is a pragmatic fix for those who use non-latin input methods.
