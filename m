From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gotify-server: init at 2.0.10
Date: Sat, 05 Oct 2019 09:09:01 +0000
Message-ID: <70441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70441
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #67384.

@Lassulus, to complement #69869, here's a working derivation of gotify server. It's the first time I've built a derivation which depends upon a yarn build and [packr](https://github.com/gobuffalo/packr). I've based most of it upon [riot-desktop.nix](https://github.com/NixOS/nixpkgs/blob/9e0720305dcb1fdb986ff84800ee4ea20048de04/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix) which is an electron app but uses `yarn2nix-moretea`.

The only thing I couldn't find a nicer way to do it, is making `servers/gotify/default.nix` require `servers/gotify/ui.nix` without adding `gotify-server-ui = callPackage ../servers/gotify/ui.nix { };` to `all-packages.nix`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70441
base-commit: 2abe2b2cdad25ce71f58f257e6edec6248f85dc7
