From: "baldo" <baldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] android-platform-tools: 26.0.2 -> 28.0.1
Date: Sat, 15 Sep 2018 21:58:28 +0000
Message-ID: <46720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46720
X-GitHub-Login: baldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updating to latest platform tools for supporting newer devices.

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

Successfully tested by flashing my Pixel 2 and perfroming remote operations via adb.

I do not have a MacOS device around for testing, but made sure the SHA256 hash for x86_64-darwin matches:
```
nix-prefetch-url "https://dl.google.com/android/repository/platform-tools_r28.0.1-darwin.zip"
path is '/nix/store/5ii60jmd4fd4r4g2f2y7f8b5i27r73g3-platform-tools_r28.0.1-darwin.zip'
117syrddq1haicwyjzd1p4pfphj0wldjs7w10fpk3n2b7yp37j1v
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46720
base-commit: d3d465e32f53dd88c2b4229c207ff7d005098f1d
