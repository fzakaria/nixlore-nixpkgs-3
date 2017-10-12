From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding ghcWithPackages doesn't seem to work anymore
Date: Thu, 12 Oct 2017 17:40:04 +0000
Message-ID: <30360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30360
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to override nix-shell derivations in my config.nix to add things like hlint, cabal-install, etc. to shell environments for my projects. I did it like this:

``` nix
{
  haskellPackageOverrides = self: super: {
    ghcWithPackages = p: super.ghcWithPackages (f: p f ++ [ f.cabal-install f.hlint f.ghcid ]);
  };
}
```

This no longer affects shell environments and I can't figure out why.

cc @peti, I think you've worked a lot on the Haskell builder

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30360
