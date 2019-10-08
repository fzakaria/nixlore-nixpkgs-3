From: "zfnmxt" <zfnmxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Best way to install old versions of GHC?
Date: Tue, 08 Oct 2019 16:03:48 +0000
Message-ID: <70633.c539584567@nixpkgs.nixlore.dev>
In-Reply-To: <70633@nixpkgs.nixlore.dev>
References: <70633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70633#issuecomment-539584567
X-GitHub-Login: zfnmxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Thank you very much for your informative reply!

My issue was indeed the bit described in the manual section you linked. This modified overlay worked:

```nix
(self: super: {
        haskell = super.haskell // {
          compiler = super.haskell.compiler // {
            ghc802 = self.nur.repos.mpickering.ghc.ghc802;
          };
        };
        nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
          inherit pkgs;
        };
      });
```

And thanks for your nice comparison of `old-ghc-nix` and old nixpkgs. I'm using the older GHC version for a stack project, so I only need the compiler and am going to stick with `old-ghc-nix` for now.
