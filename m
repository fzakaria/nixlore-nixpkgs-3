From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] locate: extend module
Date: Thu, 05 Jan 2017 19:28:40 +0000
Message-ID: <21686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21686
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Support for `mlocate` looked significantly more complete than it turned out to be

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I couldn't find a way to properly handle `includeStore` in `rename.nix` so I´m just echoing a warning for now. I think a reasonable approach would be to remove `/nix/store` from `prunePaths` when `includeStore` is set (and print a warning). I could not, however, find a way to do so without running into infinite recursion – any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21686
base-commit: a1af9cc1cf04f4cc4080d16850fbe82bc8933ec7
