From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Wed, 02 Jan 2019 04:23:02 +0000
Message-ID: <53139.c450785208@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-450785208
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've investigated a bit more and observed the following:
- firefox has emojis (using the same twemoji font) built-in, so emojis will work in _some_ cases out of the box, but it doesn't seem to fallback correctly (which is not nixos specific)
- _some_ emojis are displayed in non-QT applications without any additional fontconfig config
- all emojis seems to be correctly displayed everywhere if I copy fontconfig config to `~/.config/fontconfig/conf.d/`.
- with `fontconfig.penultimate.enable = true;` (default in nixos) and without fontconfig config emojis are not displayed in both QT and non-QT apps
- with `fontconfig.penultimate.enable = true;` (default in nixos) and _with_ fontconfig config in `~/.config/fontconfig/conf.d/` _some_ emojis are displayed in both QT and non-QT apps, and in some apps (e.g. termite, rofi) they don't respect font size

So, it works the best with `fontconfig.penultimate.enable = false;`  and config placed in `~/.config/fontconfig/conf.d/`.

Existing `twemoji-color-font` derivation doesn't work (no emojis anywhere) even when I copy supplied config to `~/.config/fontconfig/conf.d/`. That's why I've created my own derivation (I've been sucessfuly using this config on Arch before).

I think the problem is that when I copy fontconfig to `$out/etc/fonts/conf.d/` in a derivation, it's just not being using. And another problem being fontconfig-penultimate somehow conflicting with config used for emojis.

/cc @ttuegel
