From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpd: 0.20.23 -> 0.21.16
Date: Sat, 09 Nov 2019 13:41:34 +0000
Message-ID: <73112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73112
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Bump version.
- Drop obsolete patch.
- Fix API changes that break ncmpc 0.36 (which was otherwise
  broken in nixpkgs at version 0.35, cf.
  https://github.com/NixOS/nixpkgs/pull/73000#issuecomment-551841315 )

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)

Sandboxing was enabled during builds.

- Built on platform(s)
   - [×] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

On my workstation (nixos 19.09) the tests fail with this output:

    client# mpd error: Network is unreachable
    client: exit status 1
    client: output:
    (217.64 seconds)
    error: command `/nix/store/dc5xpr79li9gr0bayys0avvwzwd694j2-mpc-0.28/bin/mpc --wait -h serverALSA status' did not succeed (exit code 1)
    (848.83 seconds)
    command `/nix/store/dc5xpr79li9gr0bayys0avvwzwd694j2-mpc-0.28/bin/mpc --wait -h serverALSA status' did not succeed (exit code 1)

No ``results/log.html`` is generated. Obviously an error, but
the test fails just the same when I revert the commit.

- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [×] Tested execution of all binary files (usually in `./result/bin/`)
- [×] Determined the impact on package closure size (by running `nix path-info -S` before and after)

    /nix/store/92awbqvshidddpj4shsbb6xxyykpfygi-mpd-0.20.23     1734392       406571600
    /nix/store/3v2yvfi5zw77kvxa90c9s2y3chx544vk-mpd-0.21.16     1926736       197168440


- [ ] Ensured that relevant documentation is up to date
- [×] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73112
base-commit: 07b407743de858d8b0b4be1ce23ae2fa018f8d89
