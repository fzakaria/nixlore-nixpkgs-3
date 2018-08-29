From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More specific dependencies for arbtt are needed
Date: Wed, 29 Aug 2018 14:30:04 +0000
Message-ID: <33375.c416974843@nixpkgs.nixlore.dev>
In-Reply-To: <33375@nixpkgs.nixlore.dev>
References: <33375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33375#issuecomment-416974843
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 That is a different issue of version bounds that don't match our package set. On current nixos-unstable, this particular problem is resolved. With nixpkgs corresponding to 7db611f, this builds:
```
nix-build -E 'with import <nixpkgs> {}; haskell.lib.doJailbreak haskellPackages.arbtt'
```
