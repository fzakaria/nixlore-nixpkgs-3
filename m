From: "techhazard" <techhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add disk type storage to libvirt
Date: Tue, 11 Apr 2017 11:12:15 +0000
Message-ID: <24822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24822
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`libvirt` is currently compiled without support for the `disk` type storage resulting in an error when attempting to add one (the option is still available in `virt-manager`).

This adds a flag to the compile steps (i.e. to `./configure`) to enable the `disk` storage type. Since this requires `parted`, I've also added that. (try running this without `parted` in the arguments list, you'll see).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS:
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24822
base-commit: 7f8202bf839e150b3824dbbcba585725a076bed2
