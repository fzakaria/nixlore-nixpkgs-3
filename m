From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cde: init at 0.1
Date: Wed, 22 Mar 2017 22:54:00 +0000
Message-ID: <24225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24225
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`CDE` was an attempt to capture a binary and all it's dependencies, to create a portable package - it works by monitoring system calls and grabbing any files that are mentioned. It's quite an old package and doesn't seem to have moved much recently, but it still works well.

It works particularly well with `nix`, because you can use it along with `nix-shell` to create standalone tarballs for software that isn't available on old systems (which is more or less how I can across this - just installing `nix` wasn't an option).

Allows a mini `nix` to be transported to other systems in a neat way.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24225
base-commit: 3878242ed0984b546ef5d23fe5f7fa224d691b2a
