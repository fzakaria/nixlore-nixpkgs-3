From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: include date in standard output
Date: Sat, 02 Jul 2016 10:57:28 +0000
Message-ID: <16663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16663
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@expipiplus1 and I are working on a tool for automatically updating the revision and sha256 information in a `fetchgit` Nix expression.  When we are updating that information, we would also like to know the commit date because many packages that use fetchgit also store the commit date in a version attribute for that package.  Those packages are following a rule from the [Nixpkgs manual](https://nixos.org/nixpkgs/manual/):

> If package is fetched from git's commit then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format.

Currently, nix-prefetch-git does output a human-readable commit date on the standard error.  However, it would be useful to have the date be in the standard output of nix-prefetch-git so that we can get it with a standard JSON parser and not worry as much about its format changing.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16663
base-commit: cbcb23dcf6cdfa39fade072d9ed00fa430b6111b
