From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-config-printer: update hash to really upgrade to 1.5.7
Date: Sat, 25 Jun 2016 19:50:14 +0000
Message-ID: <16483.c228567390@nixpkgs.nixlore.dev>
In-Reply-To: <16483@nixpkgs.nixlore.dev>
References: <16483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16483#issuecomment-228567390
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't understand where that `check-symbolic.svg` file is supposed to come from. `find /nix/store/ -name check-symbolic.svg` yields nothing. Also, when comparing with system-config-printer from Ubuntu 16.04, I see no differences in the UI. And the Ubuntu version does not print any warnings.

More weird stuff with nixpkgs version: the line number in the message change from run to run:

```
run N+0: (system-config-printer.py:11958): Gtk-WARNING **: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
run N+1: (system-config-printer.py:12032): Gtk-WARNING **: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
run N+2: (system-config-printer.py:12106): Gtk-WARNING **: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
```
