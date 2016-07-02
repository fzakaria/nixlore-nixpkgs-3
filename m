From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sat, 02 Jul 2016 23:32:21 +0000
Message-ID: <15995.c230127144@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-230127144
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't use Stack without the `--nix` flag due to https://github.com/commercialhaskell/stack/issues/826. I have to use the `--nix` flag.

When I use the `--nix` flag, I have to add `nix.packages: [ ncurses.dev, ncurses.out, zlib.dev, zlib.out ]` to the initial Stack project I work on, so it caches things correctly (see https://github.com/commercialhaskell/stack/issues/440) - if I accidentally only include the headers then Stack will compile and cache the packages but I have to manually unregister them and recompile with the libraries included correctly.

Stack is very broken on NixOS for me. It's a huge pain to use.

I've started writing a script which will compile all my dependencies using Nix, then link them to the right places in my project's `.stack-work` directory. This skips all of Stacks dependency compilation and reuses the huge amount of Haskell work that nixpkgs provides.
