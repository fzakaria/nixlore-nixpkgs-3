From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker-containers: Move ExecStartPre/ExecStopPost to preStart/postStop
Date: Sat, 15 Feb 2020 21:05:39 +0000
Message-ID: <80204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80204
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes #76620.

`docker-containers` uses `serviceConfig.ExecStartPre` and `serviceConfig.ExecStopPost` to cleanup containers. These options [do not compose](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd-unit-options.nix#L27), so it is not possible to add additional commands here (e.g. to fetch secrets or run additional cleanup tasks).

Note that the additional `|| true` replaces the `-` prefix in the original values, which causes [systemd to ignore the exit code](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=).

As far as I can tell, this PR does not interfere with #77479, #74378 or #76479 but it has a conflict (easy to fix) with #63241.

###### Things done

This changes only the resulting systemd unit file by adding one layer of indirection (as it moves the `ExecStartPre` and `ExecStopPost` commands into a standalone script), so it should not break anything.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80204
base-commit: e7e1b26ec9a0236dc46dab1c3d312145d3e9576c
