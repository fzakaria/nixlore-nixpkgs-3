From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 14 Nov 2018 13:32:28 +0000
Message-ID: <45950.c438662636@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438662636
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, we will probably run into trouble with vala generated girs though (vala stuff still depends on gobject-introspection), which would mean fixing that or building a switch. So might be better to tackle it after we get this update done.

Yes, like every other hook, it should be behind a flag. I think it should be part of #46310. 

> `tracker` only install service files by default if it can find systemd at build time. Fixed by explicitly setting the systemd_user_services directory. As far as I can tell systemd is only used to decide if it should install service files.

Weird, it did install it last time I checked. I even submitted a MR fixing the symlinks. 

> Pushed stuff to my own branch, not sure how much we're supposed to bog hydra down?

We have the quota set so using hydra should be fine. If you cause a significant rebuild shortly after a previous one you can ask on #nixos-dev for cancelling the old one. 

> Edit: found a problem with `polari` too, apparently it now depends on `telepathy-idle` dbus service.

That has always been true.
