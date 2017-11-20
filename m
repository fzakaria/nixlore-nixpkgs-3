From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixopsUnstable: don't depend on external URLs
Date: Mon, 20 Nov 2017 18:31:00 +0000
Message-ID: <31869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31869
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrading `nixopsUnstable` is currently difficult because you have to generate a tarball, put it somewhere online and point the derivation to it (for example we currently use `https://static.domenkozar.com/nixops-1.5.1pre2169_8f4a67c.tar.bz2`).

Ideally, we only have to specify a git revision and sha256.

###### Things done

Instead of downloading a tarball from an external URL we build the tarball ourself by downloading nixops's source code from GitHub and importing the release.nix file.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@domenkozar ping.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31869
base-commit: 1d6f3ea2650f98ede7c6522f32ec8789398b7ea8
