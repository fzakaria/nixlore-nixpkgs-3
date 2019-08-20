From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linux: 5.2-rc7 -> 5.3-rc8
Date: Tue, 20 Aug 2019 19:00:08 +0000
Message-ID: <67111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67111
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Get ready for next mainstream kernel

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I had to remove the `--exclude='/Documentation/'` clause because I could not figure out how to make the build happy.
It will look for `Documentation/KConfig` and try to build that.
Somehow, I could not determine where it is actually told to look for that...

The fpu functions are now exported (under different names) and zfsonlinux/zfs@becdcec7b9cd6b8beaa2273495b97c06de24e9e5 picks them up from there

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67111
base-commit: 8a18c9f26148d1bcfcd9ba711d56e8bdb80899a1
