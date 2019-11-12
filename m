From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libredirect: fix argument forwarding in `open*` functions
Date: Tue, 12 Nov 2019 01:46:06 +0000
Message-ID: <73266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73266
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`libredirect` incorrectly forwards arguments of `open`, `open64` and `openat` functions when `O_TMPFILE` flag is set.

From `man 2 open`:
> The mode argument specifies the file mode bits be applied when a new  file  is  created.   This  argument  must  be supplied when O_CREAT or O_TMPFILE is specified in flags; if  neither  O_CREAT nor O_TMPFILE is specified, then mode is ignored.

This PR solves this issue: https://github.com/NixOS/nixpkgs/issues/73077 .

###### Things done
* Fixed argument forwarding in `open`, `open64`, `openat` functions
* Fixed return type of `access` function

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73266
base-commit: e3b76760e38912e5b3298dfc19f9c75e7ed2ffd9
