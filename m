From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix: add "man" to meta.outputsToInstall
Date: Thu, 25 May 2017 10:37:04 +0000
Message-ID: <26087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26087
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Due to changes in how meta.outputsToInstall works now packages that have a separate output for man pages won't have them installed by default. This should be addressed at some other level, but until then I think Nix itself needs to have man pages in its outputs.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26087
base-commit: 2e4e65c7ff03a08ae0691453b7e1bc72f3bbbb19
