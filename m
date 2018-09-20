From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 20 Sep 2018 11:40:26 +0000
Message-ID: <45950.c423151856@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-423151856
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libselinux` is specified as `Requires.private` in the `gio-2.0.pc` file, so I assume we shouldn't propagate it. 

Looking a bit more closely at `telepathy-salut` I noticed that it uses `pkgconfigUpstream`, replacing it with the default `pkgconfig` fixed the build. `pkconfigUpstream` has `vanilla` passed as true, so doesn't handle `Required.private` properly: https://github.com/NixOS/nixpkgs/blob/8b58a7187c9f3c8f1997f328c27c536effccdac3/pkgs/development/tools/misc/pkgconfig/default.nix#L17-L20 

So the correct fix is to use the default `pkgconfig` here. `pkgconfigUpstream` was only used in `telepathy-salut` which means we should perhaps just drop it?

I pushed the fix to my branch.
