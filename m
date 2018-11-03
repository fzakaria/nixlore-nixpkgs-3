From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bcachefs root support
Date: Sat, 03 Nov 2018 06:19:41 +0000
Message-ID: <49671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

bcachefs can be used with both multi-device filesystems and encrypted filesystems that are required for booting with these changes.
I've opted for the smallest changes possible to the overall nixos structure. This means I've avoided adding an option to set encrypted filesystems and detect them instead; and I've tried to be minimally invasive in stage 1 as well.
If someone has more experience with that, I would like to also support other key provision mechanisms and properly handle any errors occurring during the unlock phase (I was not sure how to prevent only part of the output, since all of it occurs on stderr).

As the principal author of luksroot.nix I would love if @oxij could take a look at this. :)

PS: Huge thanks to @cleverca22 for helping me out numerous times along the way.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49671
base-commit: dfa5a2bbc31788212722b87b61d2fe607842dd38
