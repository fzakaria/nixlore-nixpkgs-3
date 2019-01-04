From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move wayland compositors in a separate module
Date: Fri, 04 Jan 2019 17:23:16 +0000
Message-ID: <53394.c451509593@nixpkgs.nixlore.dev>
In-Reply-To: <53394@nixpkgs.nixlore.dev>
References: <53394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53394#issuecomment-451509593
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might make sense to use

- `services.xserver.displayManager.gdm` → `services.desktop.displayManager.gdm`
- `services.xserver.desktopManager.gnome3` → `services.desktop.desktopEnvironment.gnome3`

The display server the DM or DE is running is just an implementation detail.

Not sure where to fit the slim WMs like Sway or OpenBox into this, since I would expect `desktopEnvironment` to handle things like XDG modules as well — my uncertainty probably stems from the lack of composability of modules.
