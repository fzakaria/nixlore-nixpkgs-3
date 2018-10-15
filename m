From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ssh: expose StreamLocalBindUnlink sshd config option
Date: Mon, 15 Oct 2018 05:04:48 +0000
Message-ID: <48447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48447
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This option is needed on the server side for forwarding GnuPG agent connections over ssh to behave properly. With the option in question set, the directions given in https://wiki.gnupg.org/AgentForwarding work properly when connecting from a SSH client (with a hardware keystore accessible to the local agent) to a NixOS-based server (performing operations which requires those keys).

While this could otherwise be manually enabled by users using `config.services.openssh.extraConfig`, having high-utility functionality that depends on this flag being set to a non-default value argues in favor of exposing it directly.

###### Things done

- [X] Tested via `nixos-rebuild build-vm`, and validating `ssh -T` within that guest.
- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] *N/A* Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] *N/A* Tested execution of all binary files (usually in `./result/bin/`)
- [ ] *N/A* Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48447
base-commit: ac7bf94f6df33cb0b6c77d44e981246ab0da312c
