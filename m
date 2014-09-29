From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Mon, 29 Sep 2014 11:48:27 +0000
Message-ID: <3661.c57149481@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-57149481
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I was seeing the early stages of bootstrapping, it does use clang.

Another stdenv issue: I can't build zlib, because it can't unpack the source archive, because it's not using GNU tar. See https://github.com/NixOS/nixpkgs/blob/darwin-clang-stdenv/pkgs/stdenv/generic/setup.sh#L475-L479

```
$ nix-build -A zlib /Users/wmertens/Documents/Projects/nixpkgs 
these derivations will be built:
  /nix/store/pjbrzskck6c4x5ca5j4mwa4iszq4wlcv-zlib-1.2.8.drv
building path(s) `/nix/store/ah0b4zrdl02vd4xz62i4wxglj90i33nl-zlib-1.2.8'
building /nix/store/ah0b4zrdl02vd4xz62i4wxglj90i33nl-zlib-1.2.8
unpacking sources
unpacking source archive /nix/store/a048k7r603jq7sphp907zja27gpyzbx1-zlib-1.2.8.tar.gz
tar: Child died with signal 11
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/a048k7r603jq7sphp907zja27gpyzbx1-zlib-1.2.8.tar.gz
builder for `/nix/store/pjbrzskck6c4x5ca5j4mwa4iszq4wlcv-zlib-1.2.8.drv' failed with exit code 1
error: build of `/nix/store/pjbrzskck6c4x5ca5j4mwa4iszq4wlcv-zlib-1.2.8.drv' failed
```

When I use `nix-shell`, I can run `unpackPhase` but with `nix-shell --pure` it also fails.

I tried with and without `{ useChroot = true; }` in my `.nixpkgs/config.nix`, although not sure if it's doing anything with that.
