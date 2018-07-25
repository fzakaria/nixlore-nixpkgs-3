From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 25 Jul 2018 13:11:46 +0000
Message-ID: <41340.c407749023@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-407749023
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I'm still having a problem when trying to build with `stack`'s `nix` support, using `buildStackProject`.

[Here](https://github.com/cdepillabout/termonad) is my project.  Here is the [shell.nix](https://github.com/cdepillabout/termonad/blob/587822e5729b2b9aae52a033debb3338453d0a2d/shell.nix) I am using.

Here is what happens when I try to build this project on NixOS:

```sh
$ stack build --nix
...
haskell-gi-0.21.3: configure
haskell-gi-0.21.3: build
Progress: 1/12
--  While building custom Setup.hs for package haskell-gi-0.21.3 using:
      /home/illabout/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.2.0.1_ghc-8.4.3 --builddir=.stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1 build --ghc-options " -ddump-hi -ddump-to-file -fdiagnostics-color=always"
    Process exited with code: ExitFailure 1
    Logs have been written to: /home/illabout/git/termonad/.stack-work/logs/haskell-gi-0.21.3.log

    Configuring haskell-gi-0.21.3...
    Preprocessing library for haskell-gi-0.21.3..
    gcc: error trying to exec '/nix/store/hsw4smim26xm732xxi4xnpx5s1az81ld-gcc-7.3.0/libexec/gcc/x86_64-unknown-linux-gnu/7.3.0/cc1': execv: Argument list too long
    compiling .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.c failed (exit code 1)
    command was: /nix/store/frqm8gncayv83s3hrv7hpldp865gbspc-gcc-wrapper-7.3.0/bin/cc -c .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.c -o .stack-work/dist/x86_64-linux-nix/Cabal-2.2.0.1/build/Data/GI/CodeGen/GType_hsc_make.o -fno-stack-protector ...
```

Is this a known problem?  Is `buildStackProject` still not supported?
