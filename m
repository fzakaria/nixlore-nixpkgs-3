From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build util-linux with systemd support.
Date: Sun, 13 Dec 2015 16:02:56 +0000
Message-ID: <11637.c164270927@nixpkgs.nixlore.dev>
In-Reply-To: <11637@nixpkgs.nixlore.dev>
References: <11637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11637#issuecomment-164270927
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would anything special be required to ensure that util-linux is installed when systemd is? Or is it part of some "base" set?

It's required to be in the system path: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L42

> that variable would be PATH

In an ideal world, maybe, but many programs are written with an absolute path in mind. Grep `current-system` in nixpkgs to see all the hacks in place. Since it is not going away anytime soon the next-best thing is to abstract it so that we can find all usages and modify them easily.
