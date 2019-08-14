From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildRustPackage: support cross-compilation to x86_64-pc-mingw32
Date: Wed, 14 Aug 2019 09:53:05 +0000
Message-ID: <66613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66613
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Allows to build Rust packages on Windows. Intended usage scenario is:
```nix
let
  nixpkgs-mozilla = import (fetchTarball {
    url = "https://github.com/mozilla/nixpkgs-mozilla/archive/ac8e9d7bbda8fb5e45cae20c5b7e44c52da3ac0c.tar.gz";
    sha256 = "1irlkqc0jdkxdfznq7r52ycnf0kcvvrz416qc7346xhmilrx2gy6";
  });
in

with import <nixpkgs> { overlays = [ nixpkgs-mozilla ]; };

let
  rustChannel = rustChannelOfTargets "nightly" "2019-07-14" [ "x86_64-pc-windows-gnu" ];
  rustPlatform = pkgsCross.mingwW64.makeRustPlatform {
    cargo = rustChannel;
    rustc = rustChannel;
  };
in

rustPlatform.buildRustPackage {
  name = "example";
  src = lib.cleanSource ./.;

  preConfigure = ''
    export HOME=$(mktemp -d)
  '';

  cargoSha256 = "0000000000000000000000000000000000000000000000000000";
}
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Ericson2314 @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66613
base-commit: 08749c48604061a2b37ff246c2b0ee090da51440
