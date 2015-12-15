From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The zip package is built without unicode support
Date: Tue, 15 Dec 2015 10:35:23 +0000
Message-ID: <11704.c164720443@nixpkgs.nixlore.dev>
In-Reply-To: <11704@nixpkgs.nixlore.dev>
References: <11704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11704#issuecomment-164720443
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes were rather intricate, which is why I made them myself, see PR https://github.com/NixOS/nixpkgs/pull/11736.

You could also read up on packaging in the [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/). It is normal that you have to change to the build directory after the `unpackPhase`, maybe this should be expressed more clearly somewhere. The other phases did not properly work, because the `configurePhase` isn't used, and the `buildPhase` was broken, which I fixed now. The `installPhase` didn't behave as you expected, because the build environment calculates where to put the build in the `/nix/store`. You cannot normally write into it, only the build daemon can. Within your `nix-shell` do the following:

```
[nix-shell: ~/foo]$ export out=some/path/you/can/write/to
[nix-shell: ~/foo]$ export prefix=$out
```

This should redirect installing the built files for most of the cases. `typeset` in the nix-shell should tell you why my changes did the trick.

Other steps I did to fix the problem: I found out, by reading the configure script, that it should not be normally called by itself but from the Makefile. This is why the `configurePhase` isn't used, it's all done in the `buildPhase`. By fixing the `buildPhase` the zip package calls configure and finds out that it properly supports unicode and large files. N.B. I also read the gentoo ebuild of zip, as I knew it worked there, which gave me some other hints on how to build zip.
