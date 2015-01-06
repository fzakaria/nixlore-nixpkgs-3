From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression caused by "xorg-server: enable DRI3 (close #5381)"
Date: Tue, 06 Jan 2015 21:45:36 +0000
Message-ID: <5583.c68939569@nixpkgs.nixlore.dev>
In-Reply-To: <5583@nixpkgs.nixlore.dev>
References: <5583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5583#issuecomment-68939569
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing special in dmesg.

But `sudo journalctl -u display-manager -b` contained interesting info. (Thanks for the tip!)

Booting good config gives something like this:
```
[snipped]
(++) Using config file: "/nix/store/6vi4p15aabkj5vlwcjz3i543yxcrc7mw-xserver.conf"
(==) Using system config directory "/nix/store/8wwsjly5ydfc10c8y90nnzllskdy6jag-xorg-server-1.16.2.901/share/X11/xorg.conf.d"
(==) ServerLayout "Layout[all]"
(**) |-->Screen "Screen-ati[0]" (0)
(**) |   |-->Monitor "<default monitor>"
(**) |   |-->Device "Device-ati[0]"
[snipped lots more info]
```
But a bad one:
```
[snipped]
(++) Using config file: "/nix/store/4an3iyh95nwzi6p550aavv0s4y94pd3v-xserver.conf"
(==) Using system config directory "/nix/store/v0ic3nz2qkz30pgcllrgdrb4hrk05vs5-xorg-server-1.16.2.901/share/X11/xorg.conf.d"
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Type "ONE_LEVEL" has 1 levels, but <RALT> has 2 symbols
>                   Ignoring extra symbols
Errors from xkbcomp are not fatal to the X server
[THE END]
```
