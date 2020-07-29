From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Wed, 29 Jul 2020 19:55:49 +0000
Message-ID: <80198.c665875487@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-665875487
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the multiple posts, I actually found the bug. It's an [upstream issue in startx](https://gitlab.freedesktop.org/xorg/app/xinit/-/issues/9). They unset `DBUS_SESSION_BUS_ADDRESS` within startx and this is problematic.

Arch Linux patches `startx` to remove this line and `pinentry` runs fine instantiating the X dialog and not falling back to ncurses.

I will open a separate issue.
