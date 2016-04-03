From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add visual studio code editor
Date: Sun, 03 Apr 2016 03:42:58 +0000
Message-ID: <14418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14418
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the 3rd implementation variant as proposed in #14354. See that issue for details:
- [x] Still need to adapt the configuration file, which enables a vital part of the application - the extension manager. Seems like it can stay FOSS even with the configuration file pointing at official marketplace.
- [x] This PR downgrades current version of `electron` to be compatible with `vscode`. `electron` will have to follow `vscode`s version requirement in future. TODO: make seperate `electron` nix expression, just for `vscode`.
- [x] This PR shifts the injection of shared library lookup paths from the `wrapProgram` utility to `patchELF` itself. The flag `dontPatchELF` is needed, because in the `fixupPhase` the added `$out/bin` rpath is automatically removed. Additionally, both `dontPatchELF` & `dontStrip` need to be set to `false` in order for the binary to run without segfault. TODO: Move `patchELF` to `postFixup`.
###### Things done:
- [x] Tested using buildtime sandboxing (`nix-build . --option build-use-chroot true -A vscode`)
- [x] Tested using runtime sandboxing (`nix-shell -I nixpkgs=/path/to/vscode/branch --pure -p vscode`)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip --against HEAD~2"` from root of nixpkgs fork
  - [x] dependent pkg `electron` compiles & runs
  - [x] dependent pkg `vscode` compiles & runs
  - [x] Tested using `electron-quick-start`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #14354 

cc @travisbhartwell

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14418
base-commit: c68c0a3c7c3c5c35371fd448fb19c9e9702f6850
