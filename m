From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox can't find libnotify.so.4, falls back to XUL popups
Date: Sat, 17 Sep 2016 23:53:24 +0000
Message-ID: <18712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18712
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Firefox uses XUL-based notification OSD, because it seems to be unable to dlopen("libnotify.so.4"). The result is somewhat non-native look-and-feel (YMMV), as the OS integration's lacking. This seems to be a bug — rather than intentional omission — because libnotify is mentioned in the expression.

When started as `env  LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/67kcj066h5djf8g3j1566lrlm60a9p0s-libnotify-0.7.6/lib firefox` notifications _mostly_ work, so the derivation may possibly benefit from a small `makeWrapper` update.

I wrote "mostly" because there's an independent issue — notifications that have icon/image URL specified usually fail silently. This is caused by [this Firefox bug](https://bugzilla.mozilla.org/show_bug.cgi?id=858919#c22), which seems to be fixed only in Firefox 50.

If desirable (I'm new to Nix), I think I can try to make a pull request for this, but not sure how it's best to approach things and what are the policies regarding Firefox packaging.
One idea I have is making a derivation for 50a2 Developer Edition (`firefox-devedition`?), with a wrapper including libnotify path. Or maybe even 50b1, which should be released tomorrow.
Another idea is to stick with the stable version but backport all the relevant patches to 48.0.2.
All of this if it's desirable to have libnotify support, of course (which, given that it haven't seen much use, could be somewhat unstable).
### Steps to reproduce
- With a DE that supports XDG Desktop Notifications via libnotify (I'm using KDE5), install firefox (not firefox-bin)
- Make the browser emit some notification. One option is https://jsfiddle.net/yoshi6jp/Umc9A/
- Notice the notification is non-native - just a window created by Firefox itself, completely alien to the desktop environment.
- Run with `LD_LIBRARY_PATH` including `${libpng}/lib`
- Repeat the test above (keep the "icon" field empty), observe that now the notifications are native.
## Technical details
- System: 16.03.1299.a8e0739 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1299.a8e0739

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18712
