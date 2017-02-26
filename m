From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix `pkgs.haskellPackages.gtk` build. Fixes #23184
Date: Sun, 26 Feb 2017 21:29:30 +0000
Message-ID: <23228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23228
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Haskell's `gtk` package [doesn't build on `master`](http://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.gtk.x86_64-darwin) because Haskell's `gtk` package
requires the `have-quartz-gtk` flag to be built on OS X when using the Quartz backend

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested by building the following file:

```nix
let
  pkgs = import /path/to/my/local/nixpkgs {};

in
  pkgs.haskellPackages.gtk
```

The test fails before this change and succeeds after

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23228
base-commit: 392331ad58a6b5f9164ca59e3e70f3c56d476e16
