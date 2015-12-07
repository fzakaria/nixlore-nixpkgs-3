From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Mon, 07 Dec 2015 11:33:54 +0000
Message-ID: <11484.c162496689@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-162496689
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) In initrd?

2) So what? Both ways you'll have to give the same information to either
   this toposort or systemd which will do its own toposort inside. Which
   means changing `fileSystems` in some way or another.

I won't oppose if someone adds proper `after` and `before`s to systemd
units in NixOS, it just won't solve my problem in initrd, so I did this
(and applied the same thing to /etc/fstab to solve it for free in the
rest of the system, but I can remove that line if you think that no
solution at all is better).
