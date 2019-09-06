From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 09:13:49 +0000
Message-ID: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
I wanted a --all flag for nixos-option.  As a shell script, this took tens of hours to run and felt brittle.  As a direct client of the C++ nix library, it takes six seconds & feels robust.  Looking at diffs of the --all output before and after making changes in configuration.nix is amazingly helpful in understanding what's going on inside and for doing refactoring.

This implementation's output format is slightly different, and where different it is mostly an improvement (eg: indented).  I didn't try to exactly match the shell script's output format, but I am happy to pursue that if there are important automated consumers that cannot be atomically updated.

The shell script says it has an XML output mode, but it seems to do very little (it only works on non-leaf paths -- `sound` but not `sound.enable`), so I made no attempt to preserve XML output mode.

###### Things done

(I'm not sure which of these things make sense, how to do some of them, or what other testing would be useful.  I'm new to Nix.  Thanks for your help!)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nbp @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68193
base-commit: 348bafc1dfbdf7aed48d08a55231880dffe149ed
