From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt3: fix build after multiple-outputs change
Date: Sat, 16 Jul 2016 16:02:01 +0000
Message-ID: <17014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17014
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

nox-review identified 3 more dependencies (lprof, taskjuggler and twinkle) and I could make them compile successfully only when marking taskjuggler with `broken = true`.

Besides that, lprof and twinkle seem to work fine.

Let me know if we should mark taskjuggler as broken.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17014
base-commit: 2eb6300b8752b269f6e4329f1ac84456e7312b04
