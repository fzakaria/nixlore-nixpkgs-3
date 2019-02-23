From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-OpenGL for Android
Date: Sat, 23 Feb 2019 10:34:37 +0000
Message-ID: <56121.c466637015@nixpkgs.nixlore.dev>
In-Reply-To: <56121@nixpkgs.nixlore.dev>
References: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121#issuecomment-466637015
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to set these flags correctly when building for Android?

There are two functions, `pkgs.haskell.lib.enableCabalFlag` and `pkgs.haskell.lib.disableCabalFlag`, that you can use to create a variant of the default `OpenGLRaw` package with the appropriate flags enabled or disabled. You may also have to override the `Mesa` library that's being passed to the build function to some appropriate version. Check out the file `pkgs/development/haskell-modules/lib.nix`, which has lots of useful helpers to do this. https://nixos.org/nixpkgs/manual/#how-to-build-projects-that-depend-on-each-other shows how to configure those overrides in your `~/.config/nixpkgs/config.nix`.

Generally speaking, I have not been able to re-produce the error you've mentioned in your initial post.

    $ nix-build "<nixpkgs>" -A pkgsCross.aarch64-android-prebuilt.haskellPackages.OpenGL

gives no evaluation errors when I run it on a current version of Nixpkgs `master`.
