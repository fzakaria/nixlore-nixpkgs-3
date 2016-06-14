From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building wine now requires a custom gcc build
Date: Tue, 14 Jun 2016 21:48:01 +0000
Message-ID: <16235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16235
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    wine-wow-staging = 
        (callPackage <nixpkgs/pkgs/misc/emulators/wine> {
            wineRelease = "staging";
            wineBuild = "wineWow";
        });
```
```
~ $ nix-build '<nixpkgs>' -A wine-wow-staging --dry-run
these derivations will be built:
  /nix/store/07mlifsvj3nnvbq6wk4lr2wnyf95cr5k-gcc-4.9.3.drv
  /nix/store/0qybb5z3v7sqxa5d8cg2mkf9j1yz7k3j-gcc-wrapper-4.9.3.drv
  /nix/store/bp3z6mck5q6kffbydb25dl8n3slax5ka-stdenv.drv
  /nix/store/3235ydhccjs5hvcc4q4jp4c1fl3knhcc-wine-wow-1.9.11-staging.drv
```
Also tried this:
```
nix-repl> self.wine.override { wineRelease = "staging"; wineBuild = "wineWow"; }
error: Package ‘self-4.5.0’ in ‘/nix/store/bxr4qfl9xjh0jiyzlab0z3ykxhyahhbd-nixos-16.09pre85363.886c03a/nixos/pkgs/development/interpreters/self/default.nix:37’ is marked as broken, refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
```
Now wine requires a custom gcc, this wasn't needed before, can someone tell if this is needed?

@bendlas @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16235
