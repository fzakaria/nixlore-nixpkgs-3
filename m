From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] wayland: 1.17.0 -> 1.18.0
Date: Tue, 04 Feb 2020 21:22:38 +0000
Message-ID: <79237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79237
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Testing progress:
- [x] Build (native)
- [x] Cross compilation
- [x] Documentation (`withDocumentation = true`)
- [x] Some important rebuilds (subset of `nix-review`)
- [x] Some Wayland compositors (e.g. Weston, Sway, Cage, and tinywl).

TODOs:
- [x] Wait for the final release
- [x] Switch back to the tarball
  - The next tarball should work: https://gitlab.freedesktop.org/wayland/wayland/issues/141
- [x] Squash the commits (but I should probably keep some of them)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79237
base-commit: 72ce1ffa9dc1faa8e145dc307357c0f20aaea5b9
