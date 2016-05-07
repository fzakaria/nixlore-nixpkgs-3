From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bspwm: backport of socket unlink fix to 0.9
Date: Sat, 07 May 2016 08:34:41 +0000
Message-ID: <15284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15284
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Backport of https://github.com/baskerville/bspwm/commit/645ad38885bb19a33daa7bd2ec69adc1e51963d4 to bspwm 0.9.0, to fix issues with bspwm not cleaning up its socket.

Issue can be replicated on stock bspwm 0.9 via `kill -9 bspwm` and then trying to launch bspwm again.

Unnecessary in nixos master as bspwm is on 0.9.1 already.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15284
base-commit: 65f4e9d4c5d1884de2d9ee894c458e7df540e14b
