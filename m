From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gsconnect: init at 20
Date: Thu, 20 Sep 2018 21:19:24 +0000
Message-ID: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It seems like a nice gnome extension that we all want :wink:

I think this may be the 3rd or 4th known try to package this up for NixOS. And after submitting a ticket and waiting a bit they have refactored a lot of their extension to be more friendly for packaging as documented here: https://github.com/andyholmes/gnome-shell-extension-gsconnect/issues/91#issuecomment-423036690

~~Note, this is *far* from complete. The install phase is still missing and isn't working yet.~~ I just wanted to publish my WIP to reduce overlapping efforts.

cc @jtojnar

Things to do

- [x] Package nautilus-python
- [ ] Test the nautilus integration
- [x] Figure out what to do about the missing Chromium icon in the settings
- [x] Move hard-coding the program paths upstream
- [ ] Test bluetooth connection
- [x] Open tracking issues for the TODO comments
- [ ] Write some docs (something like [this](https://github.com/NixOS/nixpkgs/pull/46779/files#diff-dd4c714984d1e6e681ffa3f64117bb6b)
    - Needs to be installed using `environment.systemPackage`
    - Firewall settings
    - Native messaging hosts setup

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47059
base-commit: 6a1f20918739b798e58e5a22a89713a876b16b46
