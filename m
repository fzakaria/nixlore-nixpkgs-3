From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rPackages.pbdZMQ: fix package loading on Darwin
Date: Fri, 09 Feb 2018 16:29:09 +0000
Message-ID: <34766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34766
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When loading pbdZMQ on Darwin, R tries to find `otool` and `install_name_tool` dynamically; R invokes `system("which otool", ...)` and `system("which install_name_tool", ...)`.
In a pure environment (`nix-shell --pure`), even if having these dependencies in `buildInputs` of pbdZMQ, they are not visible from the caller, somehow, so that it fails.
Even worse in an impure environment, R calls `/usr/bin/otool`. Without installation of Xcode or Command Line Tools, you'll see a popup message saying "would you like to install the tools now?"

###### Things done

- Replaced each `system("which ...")` call by a static path to each dependency.
- Tested it using the following script:
```nix
#!/usr/bin/env nix-shell --pure

with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "darwin-r-pbdZMQ-test";
  buildInputs = [ (rWrapper.override { packages = [ rPackages.pbdZMQ ]; }) ];
  shellHook = ''
    Rscript -e 'library(pbdZMQ)'
    exit 0
  '';
}

```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/34766
base-commit: 03ad93a879d31938cc2feb1a02dc6f8bbbd59f22
