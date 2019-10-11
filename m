From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 08:09:41 +0000
Message-ID: <69559.c540962207@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-540962207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to investigate this, I've reached the conclusion that GTK doesn't use CUPS at all to find the printers, it uses dBus / avahi (or something like that) to find them. Therefor, I'm more interested in the following:

- Do you set `services.xserver.enable`? What other settings do you use for `services.xserver`?
- What is the value of `$DBUS_SESSION_BUS_ADDRESS`? In a bare TTY and in a your window environment?
- What do you put in your `.xinitrc`?

I'm addressing both of you @wkral and @dpaetzel , and whoever that's experiencing this issue as well.
