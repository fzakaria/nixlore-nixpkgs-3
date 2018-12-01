From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Sat, 01 Dec 2018 07:53:58 +0000
Message-ID: <50866.c443407978@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#issuecomment-443407978
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So me flipping on the Rust bootstrap stuff aside, here is the actual requirement.

- `rustc` build != host == target
- `buildPackages.rustc` build == host != target
- `buildPackages.buildPackages.rustc` build == host == target

It is tempting to also have: 

-`buildPackages.buildPackages.buildPackages.rustc` *prebuilt* build == host == target

But sadly we cannot do that as `buildPackages^(n+2) = buildPackages^2`, as that is they native packages and they are a fixed point.

Solution would be a `rustcBinary` derivation with a `assert` that host and target are the same. (Build platform doesn't matter since just unpacking prebuilt.)

The `rust` and `rustBootstrap` "platforms" are like stdenv in that they provide something analogous to `mkDerivation`. Likewise they should use `buildPackages.rustc[Binary]` just as stdenv uses `buildPackage.cc`—tools must be sourced from the previous stage.

Also the general pattern in those tools is `fooForXXX = XXXPackages.(buildPackages|stdenv).foo`, with `hostPackages = pkgs`. I.e. no need to every be clear about remapping platforms on the level of individual packages, instead use `buildPackages` and `targetPackages` to use a package with the `*Platforms` slid over.
