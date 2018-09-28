From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] RFC: Use systemd-tmpfiles to manage /etc symlinks
Date: Fri, 28 Sep 2018 06:12:33 +0000
Message-ID: <47453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47453
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have only minimally tested this, so please don't merge it without careful review! I'm submitting this pull request primarily to ask for comments on whether this is a good direction.

###### Motivation for this change

This eliminates a Perl script from NixOS activation; most of the necessary functionality is already in systemd.

I suspect that most of the work that's currently done in the activation script could be done with systemd-tmpfiles instead. Eventually I hope it might be possible to eliminate the activation script entirely, as well as most or ideally all of `stage-2-init.sh`, which duplicates a lot of functionality that systemd has built-in.

I set off down this road because I needed to build a read-only (squashfs) NixOS image and there are an awful lot of assumptions about writable filesystems which are difficult to reason about when they're scattered across all these impure shell and Perl scripts.

But coming back down to earth, I thought eliminating `setup-etc.pl` might be a good first step that doesn't impact much of the rest of the boot process.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47453
base-commit: c1a66a49fb2a0e9f68bc66bde4cd6984bdb122ec
