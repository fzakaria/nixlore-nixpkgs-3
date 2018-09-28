From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Fri, 28 Sep 2018 08:16:27 +0000
Message-ID: <47415.c425359210@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-425359210
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, following your (excellent) MWE instructions and invoking `cabal2nix . --shell > shell.nix && $(nix-build shell.nix)/bin/tempgloss` works.

Looking at the ldd output from both executables, it appears that the stack-built executable is linked against fewer libraries, for instance, this is missing: `libglut.so.3 => /nix/store/3s4js4zvhv2cch75lkclhf3xnpa7j0h5-freeglut-3.0.0/lib/libglut.so.3 (0x00007f7d0c817000)`

Which seems a bit odd...
