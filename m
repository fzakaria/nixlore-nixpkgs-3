From: "nc6" <nc6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revive multiple outputs for Haskell packages.
Date: Tue, 05 Dec 2017 10:51:58 +0000
Message-ID: <32112.c349268247@nixpkgs.nixlore.dev>
In-Reply-To: <32112@nixpkgs.nixlore.dev>
References: <32112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32112#issuecomment-349268247
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This was tested before the PR was opened. I can replicate your example quite happily on my branch:

```
[nc@varda:~/nixpkgs.hask-split-out]$ nix-shell -p "haskellPackages.ghcWithPackages (ps: [ps.conduit])" -I .

[nix-shell:~/nixpkgs.hask-split-out]$ ghci
GHCi, version 8.0.2: http://www.haskell.org/ghc/  :? for help
Loaded GHCi configuration from /home/nc/.ghc/ghci.conf
λ> import Data.Conduit
(0.02 secs, 0 bytes)
```

That it's broken on master is annoying, but it's not due to this being untested.
