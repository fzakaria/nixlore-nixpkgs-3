From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-pkg: you don't have permissions to modify this file.
Date: Wed, 18 Feb 2015 06:20:02 +0000
Message-ID: <6419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6419
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm using nix in fedora, with the nixpkgs-unstable channel.
Among the other things in my `config.nix`, I defined:

```
haskellDevEnv = self.haskellngPackages.ghcWithPackages (p: with p; [
  cabal-install
  structured-haskell-mode
]);
```

when I try `nix-env -iA nixpkgs.haskellDevEnv` i get this error towards the end of the installation:

```
ghc-pkg: /nix/store/s6c7wgcia36mwwq4q0k1manzi3x9ni7a-ghc-7.8.4/lib/ghc-7.8.4/package.conf.d/package.cache: you don't have permission to modify this file
builder for ‘/nix/store/xwy2dbirvjacfyb6gcbpskzyrx01mcdp-ghc-7.8.4.drv’ failed with exit code 1
error: build of ‘/nix/store/xwy2dbirvjacfyb6gcbpskzyrx01mcdp-ghc-7.8.4.drv’ failed
```

Any ideas on why this happens?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6419
