From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs and overlays don't play well together (overrides get invoked twice)
Date: Sat, 27 Jan 2018 13:21:38 +0000
Message-ID: <34086.c360984573@nixpkgs.nixlore.dev>
In-Reply-To: <34086@nixpkgs.nixlore.dev>
References: <34086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34086#issuecomment-360984573
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another data point.  An insightful one this time I hope.  I tried building a `test` attribute up bit by bit in _all-packages.nix_ to track this down and couldn't replicate the problem.

After much head scratching, I finally discovered that this only happens (in my limited testing) with the tools used by `stdenv`.  That is, if we do the following override
```nix
builtins.trace "file loaded" (
  self: super: builtins.trace ("overlay invoked: ${toString ((super.count or 0) + 1)}") ({
    count = (super.count or 0) + 1;

    gnupatch = super.gnupatch.overrideAttrs (old: { count = (old.count or 0) + 1; });
    gawk = super.gawk.overrideAttrs (old: { count = (old.count or 0) + 1; } );
    bzip2 = super.bzip2.overrideAttrs (old: { count = (old.count or 0) + 1; } );

    atop = super.atop.overrideAttrs (old: { count = (old.count or 0) + 1; } );
    strace = super.strace.overrideAttrs (old: { count = (old.count or 0) + 1; } );
    vim = super.vim.overrideAttrs (old: { count = (old.count or 0) + 1; } );
  })
)
```
the `stdenv` tools  set (the first ones) all give the unexpected `2`
```bash
nix-instantiate --eval --expr '(import <nixpkgs> { }).gnupatch.count'
nix-instantiate --eval --expr '(import <nixpkgs> { }).gawk.count'
nix-instantiate --eval --expr '(import <nixpkgs> { }).gzip.count'
```
```nix
trace: file loaded
trace: overlay invoked: 1
trace: overlay invoked: 1
2
```
while the non-`stdenv`  set (the second ones) all give the expected `1`
```bash
nix-instantiate --eval --expr '(import <nixpkgs> { }).atop.count'
nix-instantiate --eval --expr '(import <nixpkgs> { }).strace.count'
nix-instantiate --eval --expr '(import <nixpkgs> { }).vim.count'
```
```nix
trace: file loaded
trace: overlay invoked: 1
trace: overlay invoked: 1
1
```
