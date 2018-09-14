From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 14 Sep 2018 07:58:39 +0000
Message-ID: <45950.c421264674@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421264674
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now for some runtime errors :laughing:

gnome-session fails to find `gio-launch-desktop` from `glib.dev`. Wrapping gnome-session with `${glib.dev}/bin` lets us launch gdm and then gnome-shell.

It looks like it's glib itself that calls `gio-launch-desktop`: https://gitlab.gnome.org/GNOME/glib/blob/master/gio/gdesktopappinfo.c#L2728 (running `rg gio-launch-desktop --text` on the closure of the VM returned only the .../lib/libgio-2.0.so.0.5800.0). So that's probably the correct place to patch as Glib should know how to refer to itself.

https://github.com/NixOS/nixpkgs/pull/38486 have landed in staging, but `gio-launch-desktop` is still in `dev` so that shouldn't really affect us.
