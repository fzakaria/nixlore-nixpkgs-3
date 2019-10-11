From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 09:47:37 +0000
Message-ID: <69559.c540996882@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-540996882
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info.

It seems that with either one of the following options:

- `services.xserver.updateDbusEnvironment`
- `services.xserver.displayManager.startx.enable`
- `services.xserver.desktopManager.plasma5.enable`

set or unset, We get the same behavior of `$DBUS_SESSION_BUS_ADDRESS`.

@matthewbauer What is the value of  your `$DBUS_SESSION_BUS_ADDRESS`? In a bare tty and outside of it? Do you have anything set in your `.xinitrc`? What other settings do you use with `services.xserver`?
