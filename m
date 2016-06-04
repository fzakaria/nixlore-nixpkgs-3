From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] secp256k1: init (native lib, and python ffi bindings at 0.12.1)
Date: Sat, 04 Jun 2016 19:09:48 +0000
Message-ID: <15979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15979
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the [secp256k1](https://github.com/bitcoin-core/secp256k1) C lib from bitcoin-core, and [the corresponding python wrapper](https://github.com/ludbb/secp256k1-py).

There are no executables provided by either of these packages. I'm adding them because they're dependencies of [pyethereum](https://github.com/ethereum/pyethereum) (which will be coming in another PR).
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (new package, there are none)
- [x] Tested execution of all binary files (usually in `./result/bin/`) (there are none)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15979
base-commit: 495fb3214ae26b3e7c9ee09adc294ce2a6578d1f
