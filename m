From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: darktable: add version 2.0.0
Date: Sat, 09 Jan 2016 00:41:51 +0000
Message-ID: <11982.c170170218@nixpkgs.nixlore.dev>
In-Reply-To: <11982@nixpkgs.nixlore.dev>
References: <11982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11982#issuecomment-170170218
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a branch where I did update to darktable-2: https://github.com/lancelotsix/nixpkgs/commit/5354617c9096ae22aa4221782007b2539c369344

Here are the major differences:
1) In `pugixml`, instead of using `NIX_CFLAGS_COMPILE` to have `-fPIC`, you should add `-DUILD_SHARED_LIBS=ON` which is present for the exact purpose of providing dynamic libraries
2) works perfectly without overriding `NIX_CFLAGS_COMPILE`
3) I am not sure that darktable-1.x has to be maintained in nixpkgs. If yes, I would say that it would make more sense to have `pkgs.darktable` reference the 2.x branch, and add a `pkgs.darktable1` to maintain older versions
