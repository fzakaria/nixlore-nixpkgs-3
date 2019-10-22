From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On NixOS 19.09, users cannot log into gnome wayland session via GDM if user shell is zsh
Date: Tue, 22 Oct 2019 16:57:21 +0000
Message-ID: <71688.c545056968@nixpkgs.nixlore.dev>
In-Reply-To: <71688@nixpkgs.nixlore.dev>
References: <71688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71688#issuecomment-545056968
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  GDM or the user's session or something seems to maintain a lot of state if there is not a fresh boot (I'm not totally sure what it is), and it will either succeed due to having succeeded once on the same boot, or fail because it has previously failed on the same boot. I am very unsure what's happening here but the only reliable way I know of to test it is to reboot :/

Somewhat off topic, but yeah, this really isn't ideal, but have become a lot better recently in nixos-unstable, primarily due to #68492 (there's basically been a lot of trouble getting gdm/gnome-session to source a clean environment from a shell). Not sure really sure if this is backportable or not tbh, though nixos-unstable is pretty stable and you get the newest gnome-shell too :).
