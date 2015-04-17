From: "mschristiansen" <mschristiansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Define Fay with Fay Packages
Date: Fri, 17 Apr 2015 05:52:20 +0000
Message-ID: <7422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7422
X-GitHub-Login: mschristiansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just started using Nixos and have an existing Yesod project using Fay and the Fay packages fay-base, fay-text, and fay-jquery.

There are options to use the Fay compiler with commandline arguments `--fay-base` and `--include`, but this doesn't work well with auto compile infrastructure in Yesod.

One solution would be to define a combined package similar to how hoogleLocal is defined. E.g.

```
fayWithPackages = pkgs.haskellPackages.fay.override {
  packages = with pkgs.haskellngPackages; [
    fay-base, fay-text, fay-jquery
  ];
};
```

Could possibly even be defined as `nixpkgs/development/compilers/fay` to keep using cabal2nix for the Fay library.

There might be other options that I'm not aware of. Help would be much appreciated. @peti @ocharles

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7422
