From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Tue, 20 Mar 2018 15:09:31 +0000
Message-ID: <36893.c374633514@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-374633514
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Yeah, I think that should solve it too, I partly went this way so I wouldn't have to recompile gtk3 again :(
2. The gnome shell code which crashed (`imports.gi.NMA` was missing typelib):
https://gitlab.gnome.org/GNOME/gnome-shell/blob/76f09b1e49078079aaa7fcccaac3e4db867c10ce/js/misc/modemManager.js#L5
The old version which presumably used `libnm-gtk`:
https://gitlab.gnome.org/GNOME/gnome-shell/blob/2582d16ca791891a5141b8d851d925797b4ff722/js/misc/modemManager.js#L5
No idea if networkmanagerapplet is a proper part of libnm, though.
3. True, I'll try do that. There's no maintainers in `meta` so :(
