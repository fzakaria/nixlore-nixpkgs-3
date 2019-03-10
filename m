From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New `nixos` executable
Date: Sun, 10 Mar 2019 08:07:29 +0000
Message-ID: <54188.c471256635@nixpkgs.nixlore.dev>
In-Reply-To: <54188@nixpkgs.nixlore.dev>
References: <54188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54188#issuecomment-471256635
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I mentioned this before somewhere but SLNOS doesn't use `nixos-rebuild` (because there's no `/etc/nixos` equivalent in SLNOS) and does a lot of this with a simple bash script, e.g.:

> $ slnos build --on machine --for other-machine other-machine.nix
> $ slnos build --on machine --for other-machine

(both do the same thing) will build `other-machine.nix` (this will be its `configuration.nix`, but you can specify several files at the same time and it will then generate a temporary nix file with imports a-la NixOps) on `machine`, `nix-copy` over to `other-machine`. `switch`, `boot`, `test`, and etc are selected interactively after the fact, or with

> $ slnos build --on machine --for this-machine this-machine.nix temporary-networking-changes.nix --and-then test

(I do this one all the time.)

I don't see why nixos can't do the same.
