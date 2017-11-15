From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem Installing GHC on Raspberry Pi 3
Date: Wed, 15 Nov 2017 08:05:00 +0000
Message-ID: <31666.c344515428@nixpkgs.nixlore.dev>
In-Reply-To: <31666@nixpkgs.nixlore.dev>
References: <31666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31666#issuecomment-344515428
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalhauge Put the files in this gist in your `nixpkgs` overlays directory: https://gist.github.com/dhess/f81be9858aef3563cf521f099ba65ab8

You'll also need to copy/symlink the patch files referred to in `8.0.2.nix` from `nixpkgs` into your overlays directory.

The `8.0.1-binary.nix` derivation in that gist will download the Debian packages for `armv7l-linux` and `aarch64-linux` and create a binary GHC from those. Then the `8.0.2.nix` derivation uses that to bootstrap.

It's a bit hacky, but it does the trick. I've been building GHC for `armv7l-linux` and `aarch64-linux` this way for months.

The bootstrap process will probably take *ages* on an RPi3, so be prepared to wait :) Also make sure you have plenty of disk space.

Limitations/issues:

- It bootstraps from GHC 8.0.1 because I wrote this many months ago when that was the latest.

- ~~Only works for derivations that use `haskellPackages` because that is what this overlay overrides. If you try to use `haskell.packages.ghc821` or even `ghc802`, I believe you will still get that error. If I could figure out how to override the `ghc802` attributes in `haskell.compiler` and `haskell.packages`, then it would probably work for anything that uses `ghc802` to bootstrap.~~    **edit** I think I've fixed this now, as well. I'm not sure I've done the `haskell.compiler` and `haskell.packages` overriding correctly in the `haskell.nix` overlay, but it seems to work for me, anyway. There should now be a `haskell.compiler.ghc801Binary` derivation, and the `haskell.packages.ghc802` derivation (and anything that uses it, such as `haskell.packages.ghc821`) should now work on ARM systems, as well.

- ~~As you can see, it currently ignores any `overrides` you might have set on `haskellPackages` when you build for an ARM platform. This could probably be hacked to use `super`s overrides, but I don't need it as I'm using overlays with `extend` now. I'll leave this as an exercise for the reader :)~~   **edit** I think it should now respect `haskellPackagesOverrides`.

I only got this working as an overlay just yesterday -- previously, I was maintaining it as patches/my own fork against `nixpkgs` -- so I will continue improving it to make it more seamless, and will try to keep the gist updated as I go.
