From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coqPackages.math-classes: init at 2016-06-08
Date: Wed, 25 Jan 2017 22:11:29 +0000
Message-ID: <22149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22149
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
math-classes is a very cool new approach to the algebraic hierarchy based on coq's new first-class typeclass mechanism!

@jwiegley I thought I'd take this time to ask you a question, somewhat related to this PR. In my `shell.nix` for coq projects, I define
```nix
  shellHook = ''
    COQPATH=${math-classes}/lib/coq/8.5/user-contrib/
  '';
```
Is there a better way? How can I check to see whether or not the library is accessible, e.g.\ for building other coq packages?

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22149
base-commit: 152da4189329632298a29c7879b045a3204271d4
