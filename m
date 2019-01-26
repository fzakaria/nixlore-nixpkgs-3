From: "dkellner" <dkellner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.brittany fails to build
Date: Sat, 26 Jan 2019 09:43:42 +0000
Message-ID: <54534.c457817481@nixpkgs.nixlore.dev>
In-Reply-To: <54534@nixpkgs.nixlore.dev>
References: <54534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54534#issuecomment-457817481
X-GitHub-Login: dkellner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jailbreaking `brittany` and `ministat` allows the current `master` of `brittany` to compile and it appears to be working at first glance. IMO this is just a workaround, a proper fix would be to change/fix the dependency boundaries upstream.

```nix
# ~/.config/nixpkgs/overlays/haskell-brittany.nix
self: pkgs:

let
  doJailbreak = pkgs.haskell.lib.doJailbreak;
in {
  haskell = pkgs.haskell // {
    packages = pkgs.haskell.packages // {
      ghc863 = pkgs.haskell.packages.ghc863.override (oldArgs: {
        overrides = self.lib.composeExtensions (oldArgs.overrides or (_: _: {}))
          (self: super: {

            brittany = doJailbreak (self.callCabal2nix "brittany"
              (pkgs.fetchFromGitHub {
                owner  = "lspitzner";
                repo   = "brittany";
                rev    = "6c187da8f8166d595f36d6aaf419370283b3d1e9";
                sha256 = "0nmnxprbwws3w1sh63p80qj09rkrgn9888g7iim5p8611qyhdgky";
                }) {});

            multistate = doJailbreak super.multistate;

          });
      });
    };
  };

  haskellPackages = self.haskell.packages.ghc863;
}
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03pre166987.bc41317e243 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(dkellner): `"unstable-19.03pre166987.bc41317e243"`
 - channels(root): `"nixos-19.03pre166987.bc41317e243"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

*Edit: Use composeExtensions, see #44718.*
