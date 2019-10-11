From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.base_4_12_0_0 broken
Date: Fri, 11 Oct 2019 06:37:33 +0000
Message-ID: <70920.c540932523@nixpkgs.nixlore.dev>
In-Reply-To: <70920@nixpkgs.nixlore.dev>
References: <70920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70920#issuecomment-540932523
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leosbotelho Thanks for the report.  Is there some reason you're specifically trying to use `base_4_12_0_0`?

Normally, when you get GHC from nixpkgs, it comes with `base` as one of its built-in packages:
```console
$ nix-shell -p ghc
$ ghc-pkg list
/nix/store/4kb89jz02shsgh7lyx2dfnj6kjjfb01f-ghc-8.6.5/lib/ghc-8.6.5/package.conf.d
...
    base-4.12.0.0
...
```
Some of the core GHC packages have versions on Hackage later than the version provided by GHC.  For instance, in nixos-19.09, the default GHC is 8.6.5.  It provides `array-0.5.3.0` with GHC:
```console
$ nix-shell -p ghc
$ ghc-pkg list
/nix/store/4kb89jz02shsgh7lyx2dfnj6kjjfb01f-ghc-8.6.5/lib/ghc-8.6.5/package.conf.d
...
    array-0.5.3.0
...
```
However, there is actually a later version of `array` on Hackage: 0.5.4.0.  nixpkgs also provides this version:
```console
$ nix-build '<nixpkgs>' -A haskellPackages.array_0_5_4_0
...
/nix/store/cmp6cvh4035602l03bv3hlrsyzx1k3j6-array-0.5.4.0
```
-------------------------------------------------------------------------------------

So to sum up, nixpkgs provides the latest version of `base` as `base_4_12_0_0`, but it is currently not useful because base-4.12.0.0 is already packaged in with GHC.

I guess it would be ideal if `base_4_12_0_0` compiled correctly, but there shouldn't currently be any problem with it not compiling.

@peti Do you think it would be worthwhile for me to try to figure out how to get `base_4_12_0_0` to build correctly?
