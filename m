From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 19:55:55 +0000
Message-ID: <60176.c486401686@nixpkgs.nixlore.dev>
In-Reply-To: <60176@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#issuecomment-486401686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/474 is the MR I had in mind.

I can confirm this works in GNOME Shell running on Xorg (In Control Center under Universal Access enable Click Assist).

We may want to patch https://gitlab.gnome.org/GNOME/gnome-settings-daemon/blob/725d1e53fd656e1039c8da02ba0dbfd3db93b3c1/plugins/mouse/gsd-mouse-manager.c#L119, as without mousekeys being on `PATH`, the Click assist just immediately switches itself off with the only error being logged in journal.

Given that this is useful for other Xorg based desktops (even though it might need to be controlled through CLI arguments), I would still like to merge this. It is not like we are removing Xorg anytime soon, and those relying on accessibility features still depend on it anyway.
