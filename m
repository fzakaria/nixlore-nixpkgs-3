From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] thin-provisioning-tools: 0.7.5 -> 0.7.6, fix w/musl, enable parallel
Date: Tue, 15 May 2018 17:05:30 +0000
Message-ID: <40559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40559
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix with musl, update and enable parallel building while visiting.

Recent musl touches up how/when `PAGE_SIZE`/`PAGESIZE` are exported[1][2][3],
but unfortunately that doesn't fix compilation here.

This fixes build by using PAGE_SIZE from limits.h explicitly,
instead of defining local version.
Unlikely to change but might as well use what libc exports
in case it has a different value.

[1] https://git.musl-libc.org/cgit/musl/commit/?id=8e1381be44642523b5cbd1bba4d7ca20ee920b85
[2] https://git.musl-libc.org/cgit/musl/commit/?id=6ecb9c14c429cc73ace937fd7459f58f0b7a8e6e
[3] https://git.musl-libc.org/cgit/musl/commit/?id=c9c2cd3e6955cb1d57b8be01d4b072bf44058762

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40559
base-commit: 71bbe836b9d03166b4252c18b2746ad620566152
