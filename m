From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancing `lib.makeScope`
Date: Tue, 03 Mar 2020 15:34:44 +0000
Message-ID: <68967.c594012663@nixpkgs.nixlore.dev>
In-Reply-To: <68967@nixpkgs.nixlore.dev>
References: <68967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68967#issuecomment-594012663
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding splicing, I noticed that an evaluation like
```
NIX_SHOW_STATS=1 NIX_COUNT_CALLS=1 nix-instantiate --dry-run ~/Dev/nixpkgs/nixos/release-combined.nix -A nixos.tests.simple.x86_64-linux
```
calls the function `merge` in `splice.nix` 24627 times. The comment in `splice.nix` "for performance reasons, rather than uniformally splice in all cases, we only do so when `pkgs` and `buildPackages` are distinct" suggests that `splice.nix` should be a no-op when we're not cross-compiling, but apparently it's doing quite a lot. @Ericson2314 Is that expected/intended behaviour?
