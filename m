From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autorandr: 59f6aec0b -> 53d29f9
Date: Sat, 26 Nov 2016 20:47:09 +0000
Message-ID: <20744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20744
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR changes autorandr to the python branch of phillipberndt's for of autorandr.

The main reason for this is that the legacy branch seems to no longer work with a current version of xrandr, resulting in an `failed to parse 'x' as a position` error when trying to apply a profile.

In addition, disper support, the reason I believe for using the legacy branch, is no longer valid as disper itself does not support nvidia drivers of version >= 300 as of version 0.3.1 with the reasoning that those drivers support xrandr. Xrandr support however in incomplete in disper, making it effectively defunct on non-legacy hardware.


###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/20744
base-commit: 5d5346d824fdf19d5ac879bb4c98e6381d41c76d
