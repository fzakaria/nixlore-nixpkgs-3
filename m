From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build statically linked Haskell binaries?
Date: Wed, 18 Mar 2015 09:44:06 +0000
Message-ID: <6855.c82854668@nixpkgs.nixlore.dev>
In-Reply-To: <6855@nixpkgs.nixlore.dev>
References: <6855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6855#issuecomment-82854668
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronlevin, thank you very much for the detailed bug report. I really appreciate the effort you've put into setting up an easily reproducible test case!

The problems you're experiencing aren't caused by the use of `ld-options` per se, but these linker errors are the result of specifying `-static` in that stanza. Building a statically linked executable with Cabal isn't quite so easy, because Haskell distinguishes between Haskell libraries and system libraries, and it's possible to link either one of those statically but not the other. By default, Cabal uses shared libraries for everything. Now, when you add `-static` to the linker flags, the linker will try to link everything statically, but Cabal isn't aware of the fact that you're trying to do this and it hasn't configured the build accordingly. As a resullt, system libraries will be linked statically (because the linker knows how to do that), but Haskell libraries cannot be linked at all (because Cabal didn't set them up).

Now, the proper way to build statically linked Haskell libraries with Cabal is to configure the build with the flag `--disable-executable-dynamic`. If you do this, you'll get a binary with statically linked Haskell libraries and dynamically linked system libraries. If you specify `--disable-executable-dynamic --ghc-option=-optl=-static --ghc-option=-optl=-pthread`, then you'll get an all-statically linked binary.

Generally speaking, I'd recommend against hard-coding these kind of flags in the Cabal file and to leave those choices to the user running `cabal configure`. If you really want to, however, then you can remedy the code in `nixpkgsissue` by adding the attribute

```
enableSharedExecutables = false;
```

the the `nixpkgsissue.nix` file to configure the build with `--disable-executable-dynamic`.
