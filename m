From: "monacoremo" <monacoremo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.haskell.compiler.ghc883 is broken (bootstrap with ghc865-binary fails)
Date: Sat, 25 Apr 2020 08:36:00 +0000
Message-ID: <85924.c619343394@nixpkgs.nixlore.dev>
In-Reply-To: <85924@nixpkgs.nixlore.dev>
References: <85924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85924#issuecomment-619343394
X-GitHub-Login: monacoremo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks all for your help and quick responses!

As @peti suggested I reverted 3c7ef6bcd85e3e133ac6f2ab5e238934d56d902e and `pkgsMusl.haskell.compiler.ghc883` is currently building, getting much further than on ghc865-binary - looking good! I'll update once the build is done, takes quite a bit of time...

Edit: Confirmed, successfully built `/nix/store/x03kyh5mfrapm1mjrh5a5v4ygly6rzwz-ghc-8.8.3` !

I would like to contribute a fix if possible, but I'm not sure what direction would be best to take - GHC 8.8.3 binaries are [now available](https://downloads.haskell.org/~ghc/8.8.3/), would it make sense to bootstrap from there?

Edit2: Maybe it just needs `s/ncurses5/ncurses6/` in https://github.com/nixos/nixpkgs/blob/master/pkgs/development/compilers/ghc/8.6.5-binary.nix? Trying that out right now. Would that be likely to break anything else?

Edit3: Couldn't get the libtinfo.so dependency from ncurses to work for 8.6.5-binary on pkgsMusl... @dtzWill , I saw that you worked on related things, do you have an idea maybe how to solve this?
