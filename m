From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onboard: Fix gobject-introspection
Date: Sun, 01 Sep 2019 13:06:25 +0000
Message-ID: <67884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67884
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/56943

Onboard was not working under `xmonad` (AFAIK it works fine under `gnome`).

Fixed as per ticket #56943 by adding `gobject-introspection` to `buildInputs` (it's already in `nativeBuildInputs`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @johnramsden

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67884
base-commit: 72646582a477c7f8666ebfffe1b970487d2d3b93
