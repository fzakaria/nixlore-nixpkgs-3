From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma: Experimental Wayland support
Date: Mon, 23 Oct 2017 10:14:43 +0000
Message-ID: <30610.c338613307@nixpkgs.nixlore.dev>
In-Reply-To: <30610@nixpkgs.nixlore.dev>
References: <30610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30610#issuecomment-338613307
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> remember modesetting is an Xorg driver

Indeed, that was a brain fart on my side.

> That is by design! systemd user units are not for running graphical programs

I don't think that's true. Upstream KDE is (or was at least) ref http://web.archive.org/web/20170219035853/http://blog.davidedmundson.co.uk/blog/systemd-and-plasma contemplating rejigging startkde/kinit to use systemd user units to spawn its processes rather than doing it itself.

And not only that, it works! This comment is written inside of an a KDE plasma session spawned from sddm using firefox run as a systemd user session, so it looks like we're getting closer!

In order to get proper support, it looks like we need to rework quite a bit of the sddm and services.xserver infrastructure to separate out the bits that are X specific and move them into a non-X specific namespace.

My ugly hack to get to sddm to spawn plasma wayland: https://gist.github.com/0180264db635408d58fb6b9a143f0614

A few things that aren't working (as a FYI):
- font anti-aliasing isn't enabled in konsole
- the plasma pager simply doesn't show (known issue)
- we need a proper script as sessioncommand that does ```systemctl --user import-environment DISPLAY WAYLAND_DISPLAY```
- my custom keymaps are gone
