From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk: add version 9
Date: Sat, 23 Sep 2017 09:11:17 +0000
Message-ID: <29693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29693
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See [the releaes notes](http://www.oracle.com/technetwork/java/javase/9-relnotes-3622618.html).

Oracle JDK 9 does not seems to contain `jre` directory, so `oraclejre9` package now uses a dedicated archive file.

There is no 32-bit version nor arm version yet. So I didn't make `oraclejdk9` the default version for `oraclejdk` package. If Oracle releases them, I will update the package.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Sample code for testing: https://github.com/taku0/JavaSample

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29693
base-commit: f7d7c7bedfa54b97420b4b68980536cf5ba927ca
