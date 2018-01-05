From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sierra-shared-test: fix build
Date: Fri, 05 Jan 2018 22:24:32 +0000
Message-ID: <33487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33487
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using 500 libraries started failing with clang++: Argument list too long
This is enough to reproduce the issue.

/cc @Ericson2314
```
building '/nix/store/nrilbfs3sdrn45l45djrw16ghf2qsid4-macos-sierra-shared-test.drv'...
/nix/store/yss9k0xkbg44vn3wl3qzr8ybw9hs4pmx-stdenv-darwin/setup: line 1211: 19349 Abort trap: 6           bad-asdf &> /dev/null
bad-asdf should fail on sierra, OK
goo-asdf should succeed on sierra, OK
/nix/store/z5kgmw8fkgvjhpav3bk4f15rk6sfyp2z-macos-sierra-shared-test
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33487
base-commit: a8d74859e093507ebf933f52b2405877772c9373
