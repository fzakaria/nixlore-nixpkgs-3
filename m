From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 08:35:48 +0000
Message-ID: <69559.c540971905@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-540971905
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While trying to investigate this, I've reached the conclusion that GTK doesn't use CUPS at all to find the printers, it uses dBus / avahi (or something like that) to find them. Therefor, I'm more interested in the following:

I do not have Avahi enabled.

> Do you set `services.xserver.enable`? What other settings do you use for `services.xserver`?

Yes, I do. https://github.com/dpaetzel/nixos-config/blob/c176ad12eea6cffe8c7f032e17088b1e3618a169/xmonad.nix#L5

> What is the value of `$DBUS_SESSION_BUS_ADDRESS`? In a bare TTY and in a your window environment?

This variable is _empty_ in a bare TTY.

In my window environment (window manager: XMonad, display manager: lightdm) its value is: `unix:abstract=/tmp/dbus-OO7Ia2PbK7,guid=917ddec079deeb15be99d0f95da01c09`

> What do you put in your `.xinitrc`?

I don't have that file.

Thank you for your effort :)
