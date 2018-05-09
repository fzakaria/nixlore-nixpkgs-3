From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnucash: add upgrade instructions to NixOS release notes
Date: Wed, 09 May 2018 17:32:34 +0000
Message-ID: <40236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40236
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The default `gnucash` was changed from version 2.4 to 3.1, which requires manual intervention to upgrade successfully. See #39616 

This change adds to the NixOS release notes accordingly.

###### Things done

- [X] Built the NixOS manual with `cd nixpkgs; nix-build -I nixpkgs=$PWD nixos/release.nix -A manual.x86_64-linux`
- [X] Visually verified the generated documentation:

![nixos-release-notes](https://user-images.githubusercontent.com/13485450/39829633-11bf68f6-538d-11e8-8ed2-9b36bec2f0a2.png)

- [X] Tested the link in the doc to ensure it goes to the right place.
- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ~[ ] Tested execution of all binary files (usually in `./result/bin/`)~
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40236
base-commit: d9debbeacf7ddf35380a5d59f2742a14579d0fc5
