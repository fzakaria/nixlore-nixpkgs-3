From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: envForPackages (hs: with hs; [A B]) should contain all dependencies of A and B, but not A, B themselves
Date: Mon, 20 Feb 2017 23:14:32 +0000
Message-ID: <23023.c281203533@nixpkgs.nixlore.dev>
In-Reply-To: <23023@nixpkgs.nixlore.dev>
References: <23023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23023#issuecomment-281203533
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replicating that seems excessive and error-prone.

Another approach would be to put `envBuildInputs` in `passthru` which has the advantage that it then also works for ghcjsi:

```nix
{ passthru = passthru // {
    envBuildInputs = [ ghcEnv systemBuildInputs ]
      ++ optional isGhcjs ghc."socket.io"; # for ghcjsi
  };
}
```

It would also be nice to have a function like `envForPackages` to go with this PR which can be used as:

```nix
pkgs.haskellPackages.envForPackages (hsPkgs: with hsPkgs; [scientific attoparsec])
```

which will then take all the `envBuildInputs` of the given packages and produce a single environment.
