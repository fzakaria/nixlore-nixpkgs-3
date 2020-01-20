From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-install` from the installation media unable to handle `builtins.fetchGit`
Date: Mon, 20 Jan 2020 19:41:57 +0000
Message-ID: <78127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78127
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nixos-install` when run from the installation media doesn't have access to `git` which makes it unable to resolve `builtins.fetchGit` expressions in `configuration.nix`.

**To Reproduce**
Steps to reproduce the behavior:
1. Boot the installation media.
2. Proceed with the standard installation steps (`nixos-generate-config --root /mnt` etc.).
3. Edit `/mnt/etc/nixos/configuration.nix` so that it refers to `builtins.fetchGit { ... }` in at least one place.
4. Run `nixos-install --root /mnt` and see it fail.

**Expected behavior**
Would be nice if I could build any complex configurations using `nixos-install`, including ones referring to `builtins.fetchGit { ... }`.

**Screenshots**
none

**Additional context**
If I run `nix-env -i git` before running `nixos-install --root /mnt`, the installation succeeds.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7, NixOS, 20.03pre198214.4cd2cb43fb3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
???

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78127
