From: "JojOatXGME" <JojOatXGME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Sun, 18 Jul 2021 01:35:00 +0000
Message-ID: <78798.c881983466@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-881983466
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we should remove `bin/sh` and `/usr/bin/env`
> 
> I was going to argue that `/usr/bin/env` makes sense to stay because many people rely on that for script shebangs. But then I realized that such Nix-external shell scripts are no different than Nix-external binaries, but we allow the former while disallowing the latter.

I guess you could argue that binaries are build by a compiler, while shell scripts are written by hand. If you develop a binary on your local machine, you don't have to set the interpreter manually. If you write a shell script, you have to manually specify the path to `bash`. So it is a bigger annoyance for scripts then for binaries if you develop them locally. 🤔
