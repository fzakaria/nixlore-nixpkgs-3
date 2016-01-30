From: "blakesweeney" <blakesweeney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install chicken scheme on darwin
Date: Sat, 30 Jan 2016 01:54:05 +0000
Message-ID: <12686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12686
X-GitHub-Login: blakesweeney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to work around this because I don't want to allow broken. 

```
$ nix-env -i --dry-run chicken-egg2nix
(dry run; not doing anything)
installing ‘chicken-egg2nix-0.5’
error: Package ‘chicken-4.10.0’ in ‘/nix/store/bq67byr5wp5ww84lgli37icfc9aldgf7-nixpkgs-16.03pre75806.77f8f35/nixpkgs/pkgs/development/compilers/chicken/default.nix:67’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```

Also, from the error message I would not expect this error:

```
$ nix-env -i chicken-4.10.0
error: selector ‘chicken-4.10.0’ matches no derivations
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12686
