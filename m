From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma: Experimental Wayland support
Date: Mon, 23 Oct 2017 15:32:51 +0000
Message-ID: <30610.c338698789@nixpkgs.nixlore.dev>
In-Reply-To: <30610@nixpkgs.nixlore.dev>
References: <30610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30610#issuecomment-338698789
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that's true. Upstream KDE is (or was at least) ref http://web.archive.org/web/20170219035853/http://blog.davidedmundson.co.uk/blog/systemd-and-plasma contemplating rejigging startkde/kinit to use systemd user units to spawn its processes rather than doing it itself.

They have been talking about doing this for a long time with X and Wayland, but AFAICT they have never shipped a systemd unit to replace `startkde` or `startplasmacompositor`. IOW, at this time, XDG autostart is the way to go.

> we need a proper script as sessioncommand that does systemctl --user import-environment DISPLAY WAYLAND_DISPLAY

If these variables are set and exported in `startplasma` before `dbus-update-activation-environment --systemd`, then they should be imported. I believe `DISPLAY` already is for Xwayland to work.

> my custom keymaps are gone

Wayland will be using `libinput`. Plasma has partial support for configuring `libinput`, but nothing like what was available under Xorg.

> font anti-aliasing isn't enabled in konsole

I didn't catch that because I'm using Alacritty. Could you open an issue? It could be a NixOS problem.
