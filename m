From: "mkawalec" <mkawalec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callHackage creates infinite recursion in package overrides
Date: Sat, 18 Aug 2018 14:44:20 +0000
Message-ID: <45307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45307
X-GitHub-Login: mkawalec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using `callHackage` in packageOverrides, `nix-env` goes into an infinite loop

### Steps to reproduce

Use a `config.nix` file like:
```


{
  allowUnfree = true;
  packageOverrides = super: let self = super.pkgs; in with self; rec {

    haskell843Packages = super.haskell.packages.ghc843.override {
      overrides = self: super: {
        time = super.callHackage "time" "1.6.0.1" {};
      };
    };

    haskellPackages = haskell843Packages;


    myPackages = super.buildEnv {
      name = "my-packages";
      paths = with haskellPackages; [
        hackage-server
      ];
    };
  };
}
```

Then apply it with `nix-env -i my-packages`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 18.03.133114.a4e068ff9c8 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133114.a4e068ff9c8"`
 - channels(michal): `"nixpkgs-18.09pre149508.5cb9703a8fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45307
