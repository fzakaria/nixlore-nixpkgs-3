From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add a derefPath function that copies a path to the store
Date: Sat, 24 Mar 2018 12:05:05 +0000
Message-ID: <37730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37730
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function will copy a path to the nix store. The difference with
using `src = ./.` is how symbolic links are handled. Nix normally just copies those links as-is into the store.
This function can be used to dereference all symbolic links.

## Example
```nix
{ stdenv, derefPath }:
stdenv.mkDerivation rec {
  name = "hello";

  src = derefPath {
    name = "${name}-src";
    src = ./.;
  };
}
```
This is a quick and dirty fix for the following issues in `NixOS/nix`:
* https://github.com/NixOS/nix/issues/1232
* https://github.com/NixOS/nix/issues/897

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37730
base-commit: 1b27260a0b9f7ef8ca8e75743ec5d6117f029e30
