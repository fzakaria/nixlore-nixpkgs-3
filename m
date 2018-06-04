From: "wilfreddenton" <wilfreddenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Key repeat rate changed
Date: Mon, 04 Jun 2018 01:34:54 +0000
Message-ID: <22164.c394211867@nixpkgs.nixlore.dev>
In-Reply-To: <22164@nixpkgs.nixlore.dev>
References: <22164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22164#issuecomment-394211867
X-GitHub-Login: wilfreddenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that when using `gnome3` or `xfce` as my desktop manager with `gdm` as the display manager, `autoRepeatDelay` and `autoRepeatInterval` are not respected. Is this intended?

This does not work either.
```
services.xserver.displayManager.sessionCommands = ''
    ${pkgs.xlibs.xset}/bin/xset r rate 200 50
'';
```
