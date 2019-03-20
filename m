From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tomb: remove gpg symlink
Date: Wed, 20 Mar 2019 09:24:36 +0000
Message-ID: <57946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This symlink has been added [after the release of gnupg2 ](https://github.com/NixOS/nixpkgs/blame/d8f08bb088f662a16768ba4e205b2951e0a23bdc/pkgs/os-specific/linux/tomb/default.nix#L31-L32) to use the newer version instead of the legacy one. Later, when gnupg changed the `gpg` binary to be the v2 the symlink [has been modified](https://github.com/NixOS/nixpkgs/commit/e34ce9d1c551fb43742aada6bb43ccb1a52e64a1#diff-96fbca0e6304d7c85a80307ffaa30936R31) but not removed. This commit fix that.

I have tested the use of `tomb` and it work correctly.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57946
base-commit: fb16ffd8a287945d519da0f526e64370d4ca799d
