From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make firefox the default browser
Date: Sun, 23 Sep 2018 20:51:47 +0000
Message-ID: <47204.c423846972@nixpkgs.nixlore.dev>
In-Reply-To: <47204@nixpkgs.nixlore.dev>
References: <47204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47204#issuecomment-423846972
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Konqueror has become a little outdated in recent years. If we want a KDE browser by default, I would recommend [Falkon](https://en.wikipedia.org/wiki/Falkon). It uses Chromium's Blink rendering engine (qtwebengine) so is closer to a modern web browser. If this seems reasonable, I would recommended just including it in the Plasma5 module (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/plasma5.nix).

What's nice about Firefox is I think it's what most people are going to be installing anyway. It appears to be a pretty modest increase. Less than 100MB,

without firefox:
```
$ nix-build -E '(import "${builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/bd13ef5944a01f02006bcd4caafaaeba6a52d323.tar.gz"}/nixos/release.nix" {}).ova'
/nix/store/7w5gs9pinc4lmyc4bhm80mivrsf9p186-nixos-ova-19.03pre130979.gfedcba-x86_64-linux
$ du /nix/store/7w5gs9pinc4lmyc4bhm80mivrsf9p186-nixos-ova-19.03pre130979.gfedcba-x86_64-linux/*.ova
1052420	/nix/store/7w5gs9pinc4lmyc4bhm80mivrsf9p186-nixos-ova-19.03pre130979.gfedcba-x86_64-linux/nixos-19.03pre130979.gfedcba-x86_64-linux.ova

```

with firefox:
```
$ nix-build -E '(import "${builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/94bec239d56a0184629ce0cb95e4f6efcc835772.tar.gz"}/nixos/release.nix" {}).ova'
/nix/store/xn777j69y6qh802ngif1hvk7jh3f6q6z-nixos-ova-19.03pre130979.gfedcba-x86_64-linux
$ du /nix/store/xn777j69y6qh802ngif1hvk7jh3f6q6z-nixos-ova-19.03pre130979.gfedcba-x86_64-linux/*.ova
1119636	/nix/store/xn777j69y6qh802ngif1hvk7jh3f6q6z-nixos-ova-19.03pre130979.gfedcba-x86_64-linux/nixos-19.03pre130979.gfedcba-x86_64-linux.ova
```
