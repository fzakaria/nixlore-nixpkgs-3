From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: generalize beam related interpreters and packages
Date: Sat, 18 Mar 2017 07:24:11 +0000
Message-ID: <17240.c287522499@nixpkgs.nixlore.dev>
In-Reply-To: <17240@nixpkgs.nixlore.dev>
References: <17240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17240#issuecomment-287522499
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on getting this going with the latest changes from master, while adding a generic LFE builder and updating R18, R19 and Elixir versions, but I'm having some trouble wrt changes to `hex-packages.nix`.

It looks like the changes from this PR to master are basically this at beginning:
```diff
< { pkgs, stdenv, callPackage }:
> { stdenv, pkgs, callPackage, overrides ? (self: super: {}) }:

< self: rec {
> let
>   packages = self: rec {
```
and this at the end:
```diff
< }
>   };
> in stdenv.lib.fix' (stdenv.lib.extends overrides packages)
```
I don't immediately understand what that last change does... but when I try to build, e.g. R19 with my fork, I get the following:
```fish
nix-build \
  -I darwin-config=~/.nixpkgs/darwin-configuration.nix \
  ~/.nix-defexpr/nixpkgs \
  -A beam.packages.erlangR19
```
> error: attempt to call something which is not a function but a set, at ~/.nix-defexpr/nixpkgs/pkgs/development/beam-modules/default.nix:19:8

Any ideas?

/cc @LnL7, @ericbmerritt

**Edit**: I've pushed my fork now: https://github.com/NixOS/nixpkgs/compare/master...yurrriq:generalize-beam-erlang
