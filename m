From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Fri, 11 Jan 2019 11:15:59 +0000
Message-ID: <51025.c453485488@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-453485488
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit makes NixOS import Nixpkgs via `pkg/top-level/default.nix` instead of indirectly via `pkgs/top-level/impure.nix`, which makes sense because suppose new impurities are added to `impure.nix` they will not affect NixOS.

The reason why it fails becomes more visible when comparing the paths:
```
nix-repl> <nixpkgs>
/home/user/tmp/nixpkgs-51025/nixpkgs-symlink

nix-repl> (import <nixpkgs/nixos> {}).pkgs.path
/home/user/tmp/nixpkgs-51025/nixpkgs-symlink

nix-repl> (import <nixpkgs> {}).pkgs.path
/home/user/nixpkgs
```
Path is defined in `all-packages.nix` as `path = ../..;`, which clearly does not resolve the symlink by itself.
`import` does seem to [resolve symlinks](https://github.com/NixOS/nix/blob/6024dc1d97212130c19d3ff5ce6b1d102837eee6/src/libexpr/primops.cc#L92,L101).
[Guaranteed?](https://github.com/NixOS/nix/blob/875cd9da2b20a7228dd337aa007ae11ef02a220a/src/libexpr/eval.hh#L208) [Probably not](https://github.com/NixOS/nix/blob/c7bf1cdb4e98dcd845945374de97c3611401bc52/src/libexpr/eval.cc#L1638), [but maybe](https://github.com/NixOS/nix/blob/c7bf1cdb4e98dcd845945374de97c3611401bc52/src/libexpr/eval.cc#L346)

It seems that only the last path element gets resolved, which in the case of `../../..` is the symlink, but in case of `../../../pkgs/top-level/default.nix` it isn't.

@edolstra do you think that this is a behavior that should change? If not, perhaps we should have a builtin to explicitly canonicalize paths, in this case the `../../..` part of `../../../pkgs/top-level/default.nix`
