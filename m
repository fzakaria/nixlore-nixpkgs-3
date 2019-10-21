From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add namespace support to Wireguard module
Date: Mon, 21 Oct 2019 07:46:04 +0000
Message-ID: <71510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71510
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds support for creating a Wireguard interface in a network namesapce, or moving it post-creation.

inspired by [this unmerged PR](https://github.com/NixOS/nixpkgs/pull/60983), which only allowed specifying a destination namespace to move the Wireguard interface to, whereas this PR also allows specifying where the interface should be created in the first place, so that both the usecases outlined [here](https://www.wireguard.com/netns/) can be supported.

Things to note:

* Does note create the network namespaces (must be created/removed separately in `Pre`/`Post` directives)
* Special-cases the `init` string to mean "move the interface back to the init namespace"
* Defaults for both new option mean: create interface in init namespace, and don't move it
* ~No additional tests. Happy to write some, but wanted to receive feedback on the general approach first.~ Tests added.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fpletz @Mic92 @globin @zx2c4

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71510
base-commit: 21c3fabb44b01313dddb7f6ca6ce46bfb6a69585
