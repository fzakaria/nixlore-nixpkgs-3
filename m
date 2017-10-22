From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma: Experimental Wayland support
Date: Sun, 22 Oct 2017 16:33:51 +0000
Message-ID: <30610.c338490614@nixpkgs.nixlore.dev>
In-Reply-To: <30610@nixpkgs.nixlore.dev>
References: <30610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30610#issuecomment-338490614
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only issue is that systemd user units cannot run graphical programs but I'm guessing that has to do with the WAYLAND_DISPLAY variable not being set.

That is by design! systemd user units are not for running graphical programs. You probably want an XDG autostart file instead. The session manager (ksmserver for Plasma) will take care of those. Besides not running on console sessions, XDG autostart entries let you filter based on session type, e.g. you can pick certain programs to start only in a Plasma session, or only in a Gnome session, etc.

I know that NixOS encourages using user units for everything because it provides a declarative interface, but it's really not what they're for.
