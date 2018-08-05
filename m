From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Sun, 05 Aug 2018 08:38:18 +0000
Message-ID: <39871.c410505003@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-410505003
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nice, that's much cleaner. I'll rebase and get rid of the `GDM_WAYLAND_DIR` stuff and open a PR. Guess it's still a work in progress since `sessionPath` isn't being loaded due to the `xsessionWrapper` not being run:
- We could patch gdm to run the wrapper for wayland-sessions too, not super happy about it, but might be good as it makes gdm act more like sddm and lightdm.
- Or we could move `sessionCommands` into `/etc/profile` checking for eg. `XDG_SESSION_TYPE`, but that seems really ugly.
- Move more stuff into pam/systemd, which is probably best.

I'm also thinking that it might be better to patch `gnome-session` to look for its own schema in the proper place, should be more robust.
