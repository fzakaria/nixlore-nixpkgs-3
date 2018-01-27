From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs and overlays don't play well together (overrides get invoked twice)
Date: Sat, 27 Jan 2018 00:04:49 +0000
Message-ID: <34086.c360938988@nixpkgs.nixlore.dev>
In-Reply-To: <34086@nixpkgs.nixlore.dev>
References: <34086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34086#issuecomment-360938988
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another data point that, unfortunately, just makes things even more confusing (at least in my mind).

Here is a  modified version that explicitly counts the number of times things aggregate.  Both inside a `overrideAttrs` and outside of `overrideAttrs` in an overlay.
```nix
builtins.trace "file loaded" (
  self: super: builtins.trace "overlay invoked" ({
    gnupatch = super.gnupatch.overrideAttrs (old: {
      count = old.count or 0 + 1;
    });
    count = super.count or 0 + 1;
  })
)
```
```bash
nix-instantiate --eval --expr '(import <nixpkgs> { }).count'
```
```nix
trace: file loaded
trace: overlay invoked
trace: overlay invoked
1
```
```bash
nix-instantiate --eval --expr '(import <nixpkgs> { }).gnupatch.count'
```
```nix
trace: file loaded
trace: overlay invoked
trace: overlay invoked
2
```
So it seems that, while the overlay is indeed evaluated twice, the two evaluations are only aggregated inside of `overrideAttrs`.  Very strange indeed.
