From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Tue, 24 May 2016 16:54:33 +0000
Message-ID: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version 0.13.x is the latest release series of Syncthing, including many improvements and bug fixes, including a security fix:
https://forum.syncthing.net/t/syncthing-v0-13-2-and-v0-12-25-released/7421

We keep the previous release series packaged because there are 3rd party implementations that may not have been updated to 0.13.x, which is incompatible with 0.12.x.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- pkgs/top-level/go-packages.nix (syncthing): Update to 0.13.2.
  (syncthing-011): Replace with ...
  (syncthing-012): ... this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15674
base-commit: c726773f26373381331d32ed3521290c288438fc
