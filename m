From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodePackages.purescript-psa: init at 0.7.3
Date: Sat, 30 Nov 2019 08:38:58 +0000
Message-ID: <74727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74727
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add the [`purescript-psa`](https://www.npmjs.com/package/purescript-psa) package to `nodePackages`.

This was packaged live during [Nix Fridays](https://www.twitch.tv/videos/514752837) with @zimbatm.

We followed the [steps in the nixpkgs manual](https://nixos.org/nixpkgs/manual/#node.js) (adding `purescript-psa` to `pkgs/development/node-packages/node-packages-v10.json` and then running `generate.sh`).

However, a bunch of files were modified, including `pkgs/development/node-packages/node-packages-v12.nix`, `pkgs/development/node-packages/node-packages-v13.nix`, `pkgs/development/node-packages/composition-v13.nix`, and `pkgs/development/node-packages/node-env.nix`.  I committed them all (since that is what the instructions say to do), but I imagine that might not be the correct thing to do.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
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
GitHub: https://github.com/NixOS/nixpkgs/pull/74727
base-commit: 69a40eda5f9f48db6cd92570e5c8b2ea95780b46
