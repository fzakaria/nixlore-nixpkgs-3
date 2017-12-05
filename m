From: "nc6" <nc6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages is broken after #32112
Date: Tue, 05 Dec 2017 10:49:11 +0000
Message-ID: <32332.c349267541@nixpkgs.nixlore.dev>
In-Reply-To: <32332@nixpkgs.nixlore.dev>
References: <32332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32332#issuecomment-349267541
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This works fine for me on that branch:

```
[nc@varda:~/nixpkgs.hask-split-out]$ nix-shell -p "haskellPackages.ghcWithPackages (ps: [ps.conduit])" -I .

[nix-shell:~/nixpkgs.hask-split-out]$ ghci
GHCi, version 8.0.2: http://www.haskell.org/ghc/  :? for help
Loaded GHCi configuration from /home/nc/.ghc/ghci.conf
λ> import Data.Conduit
(0.02 secs, 0 bytes)
```

If it's broken in master, I assume it's some other commit that's broken it.
