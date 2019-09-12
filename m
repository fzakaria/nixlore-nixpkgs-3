From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cacert: simplify setupHook
Date: Thu, 12 Sep 2019 20:16:04 +0000
Message-ID: <68614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68614
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the `cacert` `setupHook`, which sets `NIX_SSL_CERT_FILE`, triggers for each dependency at `$targetOffset`. It does not trigger in cases where there are no such dependencies. When not cross-compiling, `cacert` triggers on itself, but, when cross compiling, a dependency at `$targetOffset` is often lacking.

I propose directly setting `NIX_SSL_CERT_FILE` in the `setupHook`, but perhaps there is a more idiomatic way of implementing this sort of hook.

###### Motivation for this change

To make the `cacert` `setupHook` more robust, particularly in the case of cross-compilation.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68614
base-commit: 268d510024e93bba77112fdd4c09dc8eb6f293d9
