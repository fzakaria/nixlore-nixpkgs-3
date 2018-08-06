From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add gnome wayland support
Date: Mon, 06 Aug 2018 12:54:42 +0000
Message-ID: <44497.c410698079@nixpkgs.nixlore.dev>
In-Reply-To: <44497@nixpkgs.nixlore.dev>
References: <44497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44497#issuecomment-410698079
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea how to get the `graphical-session.target` running?

Not sure. These might be relevant:

* https://gitlab.gnome.org/GNOME/gdm/issues/396
* https://gitlab.gnome.org/GNOME/rygel/issues/106

The following presentation looks extra interesting.

https://lists.freedesktop.org/archives/systemd-devel/2018-June/040952.html

> True, there's not really any reason to switch on XDG_CURRENT_SESSION, users probably want functional software if they happen to currently run something else than Gnome.

For GNOME Flashback and Elementary, I have changed it to https://github.com/jtojnar/nixpkgs/commit/b5b2d8d92ec95c30068457108421ac5f31c841c1 but removal of the condition might make sense too.

> I'm not opposed to that. It should be noted that `sessionCommands` are currently sourced for X sessions from extraSessionFilePackages, due to the `xsessionWrapper`.

Right. I would actually expect most of the things in the `xsessionWrapper` to be in the `xsession` instead. After all, upstream sessions should be launching most of these themselves, there should only be the Xorg things, see `${gnome3.gdm}/etc/gdm/Xsession`.

> So people might end up «upgrading» to wayland without any warning which could be jarring.

I would not worry about that. If the Wayland session fails to start for some reason, `gnome-xorg` will be selected automatically.

Actually, I am not sure GDM even respects default DE nixos option. I think it uses the user’s last selected one.
