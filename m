From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: shrink derivation size
Date: Mon, 04 Apr 2016 01:55:38 +0000
Message-ID: <14434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14434
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up of #14418: This PR shrinks derivation size from ~337MB to ~121MB, which is around the same size as the downloadable, pre-built binary.
###### Things done:
- [x] Tested using buildtime sandboxing (`nix-build . --option build-use-chroot true -A vscode`)
- [x] Tested using runtime sandboxing (`nix-shell -I nixpkgs=. --pure -p vscode`)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested pkgs depending on change (`nix-shell -p nox --run "nox-review wip --against HEAD~1"`)
  - [x] dependent pkg `vscode` compiles & runs
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14434
base-commit: 560b15a27be32a79dce9c7570e186ed202a89f29
