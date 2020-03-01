From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.CryptSSLeay: 0.72 -> 0.73_06
Date: Sun, 01 Mar 2020 13:57:32 +0000
Message-ID: <81438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81438
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build by updating to latest upstream.

ZHF: #80379
https://hydra.nixos.org/build/113445362

dependencies:
perlPackages.BytesRandomSecure: init at 0.29
perlPackages.CryptRandomSeed: init at 0.03
perlPackages.CryptRandomTESHA2: init at 0.01

rt build error is fixed in #80677

  1 package failed to build:
- rt

  11 package built:
- debian-devscripts (debian_devscripts)
  - ikiwiki
  - longview
  - perl528Packages.BytesRandomSecure
  - perl528Packages.CryptRandomSeed
  - perl528Packages.CryptRandomTESHA2
  - perl528Packages.CryptSSLeay
  - perl530Packages.BytesRandomSecure
  - perl530Packages.CryptRandomSeed
  - perl530Packages.CryptRandomTESHA2
  - perl530Packages.CryptSSLeay

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81438
base-commit: 21c971a7322ae3f6fde8eb33b49322e384e45fac
