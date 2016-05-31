From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmuxinator: 0.6.9 -> 0.8.1
Date: Tue, 31 May 2016 17:52:55 +0000
Message-ID: <15870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15870
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrade tmuxinator package to version 0.8.1 and change the build from `bundlerEnv` to `buildRubyGem`.

This is because the stub created by `bundleEnv` has [BUNDLE_FROZEN](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundler-env/gen-bin-stubs.rb#L35) environment variable set which unfortunately get inherit to processes running under Tmuxinator. This environment variable breaks Bundler for local projects (e.g. calling `bundle update` inside Tmuxinator), and/or Vagrant installed by official packages in Mac OS X which bundle its own libraries and perform some path rewriting.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [X] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15870
base-commit: f44e70a68bd33721384b1027f30d3d8f3a085c15
