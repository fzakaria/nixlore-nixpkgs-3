From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vscode: switch to unfree, binary package
Date: Mon, 04 Apr 2016 16:54:55 +0000
Message-ID: <14447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14447
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation:

As described in [#14354](https://github.com/NixOS/nixpkgs/issues/14354#issuecomment-205269346), the current `vscode` derivation fails to build on hydra, due to the expression depending on `npm install`.
There are a lot `nodePackage` dependencies that are missing in the `nixpkgs` collection (some of them must be natively build). I guess that would take quite some effort to get `vscode` to successfully build from source.
Hence, this PR switches the drv to use the unfree, pre-built binary and patchElf it accordingly. That could be changed in future of course.
###### Questions:

I don't have a Mac to test this, how does the binary find the shared libraries on a darwin architecture? AFAIU, patchELF only works on linux platforms. Should I remove `darwin` as a build target for this derivation?
###### Things done:
- [x] Tested using buildtime sandboxing (`nix-build . --option build-use-chroot true -A vscode`)
- [x] Tested using runtime sandboxing (`nix-shell -I nixpkgs=. --pure -p vscode`)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` from root of nixpkgs fork
  - [x] dependent pkg `vscode` compiles & runs
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #14354

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14447
base-commit: c5741f5f52247e871e9615ecbd024dd3aafd2548
