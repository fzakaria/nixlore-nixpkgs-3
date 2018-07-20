From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 20 Jul 2018 10:40:06 +0000
Message-ID: <41340.c406563026@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-406563026
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Thanks a lot for the explanation and code!  It is really helpful!

I think I am having the same problem as i-am-the-slime.  I am trying to use `stack` to build a package with `buildStackPackage`, but it is failing with the `Argument list too long` error.

I tried to use your version of `stack` from `static-haskell-nix/survey/default.nix`.  `stack` appears to build fine (except that it took a long time to build because I couldn't get cachix working), but it seems not to have fixed the problem. It still fails with the same error when trying to build `haskell-gi`:

```sh
$ stack build --fast
haskell-gi-0.21.3: configure
haskell-gi-0.21.3: build
Progress: 1/12
--  While building custom Setup.hs for package haskell-gi-0.21.3 using:
      /home/illabout/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.2.0.1_ghc-8.4.3 --builddir=.stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1 build --ghc-options " -ddump-hi -ddump-to-file -fdiagnostics-color=always"
    Process exited with code: ExitFailure 1
    Logs have been written to: /home/illabout/git/termonad/.stack-work/logs/haskell-gi-0.21.3.log

    Configuring haskell-gi-0.21.3...
    Preprocessing library for haskell-gi-0.21.3..
    gcc: error trying to exec '/nix/store/imfm3gk3qchmyv7684pjpm8irvkdrrkk-gcc-7.3.0/libexec/gcc/x86_64-unknown-linux-gnu/7.3.0/cc1': execv: Argument list too long
    compiling .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.c failed (exit code 1)
    command was: /nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/cc -c .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.c -o .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.o -fno-stack-protector -fno-stack-protector -D__GLASGOW_HASKELL__=804 -Dlinux_BUILD_OS=1 -Dx86_64_BUILD_ARCH=1 -Dlinux_HOST_OS=1 -Dx86_64_HOST_ARCH=1 -I/nix/store/12y8lyrwiaxmhpz6vmdb1rdb3s509q1m-xz-5.2.4-dev/include -I/nix/store/28x7gibl6gf1c165d5jnlayzyqghyfn8-gdk-pixbuf-2.36.12-dev/include -I/nix/store/2fmmlcn6apvmndlzbqarxf3vbdp1kxcy-cups-2.2.6-dev/include -I/nix/store/2z9hyi2c3k0bwiqicml7y3xx2hnqcsmf-xcb-util-0.4.0-dev/include -I/nix/store/307bxzghi2r3r6x5ajc3cn2x04f27hbj-libdrm-2.4.92-dev/include -I/nix/store/34illdyfm3k676akas85kr5zc54vjqx7-graphite2-1.3.6/include
...
```

Here is my code if you want to play around with it yourself:

https://github.com/cdepillabout/termonad

If you have `nix` and `stack` installed, you should be able to reproduce this error with the following commands:

```sh
$ git clone git@github.com:cdepillabout/termonad.git
$ cd termonad
$ git checkout 8d371be175c3bb40c2204fefe538462ff9a5186b
$ stack --nix build
...
gcc: error trying to exec '/nix/store/imfm3gk3qchmyv7684pjpm8irvkdrrkk-gcc-7.3.0/libexec/gcc/x86_64-unknown-linux-gnu/7.3.0/cc1': execv: Argument list too long
...
```

Here's the commit before I started using your stuff (this also fails with the exact same error):

https://github.com/cdepillabout/termonad/commit/fa237b46238819384a2b185e10a51511af26bc08

Here's the commit where I start using your `survey/default.nix` file (this fails with the error pasted above):

https://github.com/cdepillabout/termonad/commit/8d371be175c3bb40c2204fefe538462ff9a5186b

(I am relatively new to nix, so it is possible that I am just making a stupid mistake with my nix code above.)

Is there any way to work around this problem?  Ideally I could just go back to 17.09, but that doesn't have a GHC-8.4.3 derivation I can easily use.
