From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 14 Nov 2018 11:17:33 +0000
Message-ID: <45950.c438627936@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438627936
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we will probably run into trouble with vala generated girs though (vala stuff still depends on gobject-introspection), which would mean fixing that or building a switch. So might be better to tackle it after we get this update done.

`tracker` only install service files by default if it can find systemd at build time. Fixed by explicitly setting the systemd_user_services directory. As far as I can tell systemd is only used to decide if it should install service files.

Pushed stuff to my own branch, not sure how much we're supposed to bog hydra down?

Edit: found a problem with `polari` too, apparently it now depends on `telepathy-idle` dbus service.
