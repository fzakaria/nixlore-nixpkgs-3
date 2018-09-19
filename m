From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 19 Sep 2018 17:56:12 +0000
Message-ID: <45950.c422899247@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-422899247
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there's few failures left: pushed a few fixes to https://github.com/hedning/nixpkgs/tree/gnome-3.30. I just added `libselinux` and `libsepol` (which it also complained about) to `telepathy-salut`. But I guess it might indicate something wrong with glib as building with selinux is new for us. Nothing enlightening in the NEWS file though.

Apart from that I found a run time bug in gnome-shell today. When trying to connect to a network, clicking the `Connect` button doesn't do anything, Seems like it's an upstream bug: https://gitlab.gnome.org/GNOME/gnome-shell/commit/33ffdd60611e8e8d0018680dd97bcbd0e98c6b4b so we should probably pick that patch.
