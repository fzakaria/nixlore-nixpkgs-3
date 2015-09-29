From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binary caches for Haskell packages with profiling enabled?
Date: Tue, 29 Sep 2015 22:16:09 +0000
Message-ID: <10143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10143
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to have something like this, so that we can get a binary cache for Haskell packages compiled with profiling enabled?

``` nix
# NOTE: this is just some mock code so that you get the idea. 
# Ideally this expression will be written in whatever way it is acceptable
# within `pkgs/top-level/haskell-packages.nix`
pkgs.haskell.packages.ghc7102_profiling = pkgs.haskell.packages.ghc7102.override {
  overrides = self: super: {
    mkDerivation = args: super.mkDerivation (args // { 
      enableLibraryProfiling = true; 
      enableExecutableProfiling = true; 
    });
  }
}
```

Or maybe there's a better solution? I don't know, I'm just putting the idea out here :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10143
