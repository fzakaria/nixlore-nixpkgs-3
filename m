From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jd-gui: 0.3.5 -> 1.4.0
Date: Tue, 26 Jun 2018 17:10:54 +0000
Message-ID: <42623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42623
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Bump `jd-gui` to 1.4.0, which is now available on GitHub, is GPL3, and is buildable from source.

The project uses Gradle, so an incantation was lifted from the [mucommander](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/mucommander/default.nix) derivation to add all Maven dependencies to a fixed-output derivation.

Rather than rewrite the build script to apply the local dependency repo, I use Gradle's `--init-script` option for a more robust approach.

cc maintainer: @thoughtpolice

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42623
base-commit: 352995d79b9fac78c7414a8c880662892ed495cc
