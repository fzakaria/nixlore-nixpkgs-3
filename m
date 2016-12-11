From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv 3.1.0: add patch fixing python use of FlannBasedMatcher.add
Date: Sun, 11 Dec 2016 21:33:00 +0000
Message-ID: <21086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21086
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Patch is from https://github.com/opencv/opencv/pull/6009, corresponding to
opencv commit 05cfe28612fd8dc8fb0ccb876df945c7b435dd26. Upstream doesn't seem
particularly enthusiastic about a 3.1.x point release, so who knows when
this fix would otherwise see the light of day.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21086
base-commit: 1bb96c202dada87398cc88ec64f15fbee0d1477a
