From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages.pulp : init at 11.0.2
Date: Thu, 14 Sep 2017 13:45:09 +0000
Message-ID: <29374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29374
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To add [pulp](https://github.com/purescript-contrib/pulp): A build tool for PureScript projects.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p purescript nodePackages.pulp --run 'pulp --version'
    Pulp version 11.0.2
    purs version 0.11.6 using /nix/store/58gl3vnw5h8hzcpqa4ii836nbw3cn5mz-purescript-0.11.6/bin/purs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29374
base-commit: 49446109035a8e041dcd57759af3226ab9b0337d
