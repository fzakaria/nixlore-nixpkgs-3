From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add skypeforlinux beta (new)
Date: Sun, 23 Apr 2017 16:54:10 +0000
Message-ID: <25155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25155
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add skypeforlinux client. See #25152 for details.

###### Things done
* Add skypeforlinux package script (copied most part from slack since they are very similar)
* Add skypeforlinux to all-packages.nix

What's working (tested): audio calls, group calls, smiles, inline media
What's not working: credentials are not saved to keychain so user need to input them each time skype starts

 

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25155
base-commit: d965e119f2a3bced33b7eb56d7235159d57306d9
