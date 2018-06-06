From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] netbsd.compat: fix build with musl
Date: Wed, 06 Jun 2018 13:20:51 +0000
Message-ID: <41537.c395065868@nixpkgs.nixlore.dev>
In-Reply-To: <41537@nixpkgs.nixlore.dev>
References: <41537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41537#issuecomment-395065868
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to make this succeed:
> nix-build --arg crossSystem '(import <nixpkgs/lib>).systems.examples.musl64' -A netbsd.compat

Is that the right way to use Musl?

@dtzWill had me testing with this:
```
nix-build --arg localSystem '{config="x86_64-unknown-linux-musl";}' -A netbsd.compat
```
Which hopefully still works.

Either way your changes look good. No need to build install for musl if it's already available in buildPackages.
