From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: difference package version between nix-shell and nix-env
Date: Sat, 12 Oct 2019 00:20:55 +0000
Message-ID: <70959.c541262597@nixpkgs.nixlore.dev>
In-Reply-To: <70959@nixpkgs.nixlore.dev>
References: <70959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70959#issuecomment-541262597
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. i refer the command for man page:
```
larrys-MacBook-Pro:~ larluo$ nix-shell --version
nix-shell (Nix) 2.2.2

larrys-MacBook-Pro:~ larluo$ man nix-shell  | sed -n '280,300p'
       NIX_BUILD_SHELL
           Shell used to start the interactive environment. Defaults to the
           bash found in PATH.

EXAMPLES
       To build the dependencies of the package Pan, and start an interactive
       shell in which to build it:

           $ nix-shell '<nixpkgs>' -A pan
           [nix-shell]$ unpackPhase
           [nix-shell]$ cd pan-*
           [nix-shell]$ configurePhase
           [nix-shell]$ buildPhase
           [nix-shell]$ ./pan/gui/pan

       To clear the environment first, and do some additional automatic
       initialisation of the interactive shell:

           $ nix-shell '<nixpkgs>' -A pan --pure \
               --command 'export NIX_DEBUG=1; export NIX_CORES=8; return'

EXAMPLES
       To build the dependencies of the package Pan, and start an interactive shell in which to build it:

           $ nix-shell '<nixpkgs>' -A pan
           [nix-shell]$ unpackPhase
           [nix-shell]$ cd pan-*
           [nix-shell]$ configurePhase
           [nix-shell]$ buildPhase
           [nix-shell]$ ./pan/gui/pan

       To clear the environment first, and do some additional automatic initialisation of the interactive shell:

           $ nix-shell '<nixpkgs>' -A pan --pure \
               --command 'export NIX_DEBUG=1; export NIX_CORES=8; return'
```
