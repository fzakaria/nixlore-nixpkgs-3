From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zoom-us: update && added new field to `meta` attributes
Date: Tue, 29 May 2018 17:03:36 +0000
Message-ID: <41215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41215
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
zoom-us upgrade.

Second commit adds `releaseNews` meta-attribute. If it is controversial or unwanted, that commit may be dropped. Personally, I often find it hard to find the release news link in google, so I propose to document found one in nixpkgs.

And made meta.nix doc more secure (!) by making all links to GNU hello https://

And fixed homepage link for GNU hello - previously it was a link to manual, not homepage.
EDIT: reverted this change, there are plenty of references, need to change them all, but this is out of scope for this PR.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41215
base-commit: 0450c7f5f3b197a27e3d75544ec062adc46ef47e
