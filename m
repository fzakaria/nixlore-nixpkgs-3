From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setup.hi: openBinaryFile: permission denied
Date: Thu, 06 Nov 2014 03:11:42 +0000
Message-ID: <4851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4851
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that in projects without Setup.hs, things can go bad:

```
[pbuilding /nix/store/4asbs1ii2ywddvjnr7svab88g5xl2hk0-haskell-yi-fuzzy-open-ghc7.8.3-0.1.0-shared
[punpacking sources
[3punpacking source archive /nix/store/4f1maqg257jkpwsh780b3g5y1cnja41w-hh13rqhbwbafz026rshhbpp6067qk8b5-git-export
[qsource root is hh13rqhbwbafz026rshhbpp6067qk8b5-git-export
[q[ppatching sources
[q[pconfiguring
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /tmp/nix-build-haskell-yi-fuzzy-open-ghc7.8.3-0.1.0-shared.drv-0/Main.o )
/nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hi: openBinaryFile: permission denied (Permission denied)
```

But it's not a constant failure. Below the first (in time) green build is the initial run where nix-supplied Setup.hs worked fine. Then two failures due to the error above. Then a success after I added a Setup.hs to the project.

![fails](http://fuuzetsu.co.uk/images/1415243378.png)

So it seems we have a bug somewhere.

I would post direct links to the builds but the Hydra in question is not public: let me know if that's needed and I'll try to arrange something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4851
