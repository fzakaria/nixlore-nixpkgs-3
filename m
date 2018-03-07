From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin-frameworks: cleanup
Date: Wed, 07 Mar 2018 19:05:01 +0000
Message-ID: <36441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36441
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

None of these build because they don't exist in the 10.10 sdk anymore.
```
installing
cp: cannot stat '/nix/store/aihgjdf0jbhnhnflyaxasmfhb03nlj8l-MacOS_SDK-10.10/Library/Frameworks/Python.framework/Versions/2.7/Headers': No such file or directory
builder for '/nix/store/x3yvwipqjb3v9qb614i60inzim2mj719-apple-framework-Python.drv' failed with exit code 1
```
/cc @copumpkin

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36441
base-commit: cbed7cdaf0d922ed0ef0a0881ee7caac29698e83
