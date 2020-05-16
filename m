From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reloading sway crashes stuff
Date: Sat, 16 May 2020 18:12:02 +0000
Message-ID: <87962.c629685976@nixpkgs.nixlore.dev>
In-Reply-To: <87962@nixpkgs.nixlore.dev>
References: <87962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87962#issuecomment-629685976
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange, on my test PC this does even crash Sway itself... :o
Sometimes I can reload Sway once with neither Sway nor Firefox crashing.

This is my debug output from Sway:
```
2020-05-16 19:58:33 - [xwayland/xwm.c:1305] unhandled X11 event: MappingNotify (34)
[ This message is repeated 45 times! ]
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported maximum keycode 569, clipping.
>                   X11 cannot support keycodes above 255.
> Warning:          Unsupported high keycode 372 for name <I372> ignored
>                   X11 cannot support keycodes above 255.
>                   This warning only shows for the first high keycode.
Errors from xkbcomp are not fatal to the X server
[ The xkbcomp error is repeated 27 times! ]
2020-05-16 19:58:33 - [main.c:521] Missing a required Wayland interface
Gdk-Message: 19:58:33.647: Error reading events from display: Broken pipe
2020-05-16 19:58:33 - [common/ipc-client.c:88] Unable to receive IPC response
(EE) failed to read Wayland events: Broken pipe
Gdk-Message: 19:58:33.652: Error 104 (Connection reset by peer) dispatching to Wayland display.
Gdk-Message: 19:58:33.647: Error reading events from display: Broken pipe
```
I think the XWayland errors are unfortunately normal, but the following error seems interesting:
```
2020-05-16 19:58:33 - [main.c:521] Missing a required Wayland interface
```
But I think/hope that this is an upstream issue (most likely in Sway or wlroots) and doesn't just affect NixOS (though it might not affect some other distributions due to e.g. different library versions).

**Update:** Now Sway crashes deterministically when I reload it for the second time (even without Firefox, e.g. with Alacritty or even without any application). This seems pretty troubling :o

**Update2:** And now it again only happens with Firefox. Unfortunately this seems pretty difficult to reproduce. I'm also not sure where that `[main.c:521]` error really comes from.

**Update3:** At least holding down the key combination to reload Sway for a few seconds works reliably to crash Sway though it can take multiple attempts (had to release all keys and repeat the procedure). Then Sway crashes with code `139` (before this trick it sometimes crashed with exit code `0`). But this seems to be due to a different error (though this is probably due to some race conditions and both error messages are likely unrelated, at least the second one):
```
2020-05-16 20:40:20 - 2020-05-16 20:40:21 - [common/ipc-client.c:88] Unable to receive IPC response
date: write error: Broken pipe
```
I'm unfortunately out for today.
