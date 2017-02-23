From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Thu, 23 Feb 2017 21:11:23 +0000
Message-ID: <23122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Go 1.8 was recently released.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This should resolve issue #20082.

I haven't fully tested all packages that may depend on this (Real Life time constraints). If there are people using Go that are interested in this, I'd appreciate the help testing that this doesn't produce major breakage.

Maintainers: not sure if it's "correct" for me to `go = go_1_8` instead of keeping it at `go_1_7`? Maybe if I didn't retarget that attribute it would be more "okay" to not test as many packages as may depend on Go?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23122
base-commit: 82fda65c8a6ff488c46e8a3f66538aac2421bdc9
