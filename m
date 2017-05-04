From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Thu, 04 May 2017 15:05:36 +0000
Message-ID: <25023.c299213117@nixpkgs.nixlore.dev>
In-Reply-To: <25023@nixpkgs.nixlore.dev>
References: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023#issuecomment-299213117
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched a little deeper and was able to find some related bugs:
- [Opensuse 1022830](https://bugzilla.opensuse.org/show_bug.cgi?id=1022830)
- [KDE 367499](https://bugs.kde.org/show_bug.cgi?id=367499)
- [Mozilla 1269274](https://bugzil.la/1269274)
- [GNOME 757142](https://bugzilla.gnome.org/show_bug.cgi?id=757142)

So it seems to be is a GTK *bug/regression/new feature*, caused by [this commit](https://git.gnome.org/browse/gtk+/commit/?id=bdf0820c501437a2150d8ff0d5340246e713f73f).

To my surprise, this new behavior was intentional and the bug is [marked as WONTFIX](https://bugzilla.gnome.org/show_bug.cgi?id=757142)! Here are the answers from the creator of the commit:

>> Users using a HiDPI setup will now have to edit multiple configuration files
>> to achieve the same result.
>
> I don't consider this a serious problem. Once you are editing files in /etc/X11 manually, all bets are off anyway.

> Yes. You need to have a properly configured system for software to work as intended. I think you're overstating the problem of going from
> "I have to edit /etc/X11/xorg.conf"
> to
> "I have to edit /etc/X11/xorg.conf and /etc/X11/Xdefaults"

There was a [discussion to workaround this](https://bugs.freedesktop.org/show_bug.cgi?id=98909) in freedesktop.org, but it seems there it no hope to see that fixed in Xorg:

> ... There is absolutely no reason why it should be up to Xorg to bend over backwards to work around breakage _explicitly introduced_ by external developers. Xorg already provides a multitude of tools to expose DPI information (core API about display width and resolution, XRANDR information). If the toolkit refuses to use them, that's the toolkit issue, and users should complain with the toolkit developers (or work around the toolkit breakage in whatever way they can).

I believe this affects all the GTK3 packages in high resolution systems, which is unfortunate, considering that high resolution displays are increasingly common. That said, it seems there are some possible solutions:

1. Add the [suggested patch](https://bugzilla.gnome.org/attachment.cgi?id=344123&action=diff) to revert the GTK bug, without hope that it will be fixed upstream.
2. Workaround the bug, somehow setting `Xft.dpi` according to `services.xserver.dpi` (**edit:** or maybe `fonts.fontconfig.dpi`)
3. Revert the move of Firefox to GTK3, solving the problem only for Firefox.
4. Document somewhere the need to edit `~/.Xresources` and add `Xft.dpi` there to match `services.xserver.dpi`.

I solved the problem locally adding the setitings in `~/.Xresources`, which solves my immediate problem, but I think it is the ugliest workaround for the problem.

**Edit:** Related to #18559
