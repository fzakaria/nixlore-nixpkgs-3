From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: melpaStablePackages.evil-magit fails because it cannot find git
Date: Mon, 13 Aug 2018 08:12:33 +0000
Message-ID: <44971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44971
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My emacs config looks like this:

```
  ((emacsPackagesNgGen emacs).emacsWithPackages (epkgs: [
        epkgs.melpaStablePackages.evil-magit
    ]))
```

This fails as of recently due to:

```
building '/nix/store/isxb3zy7cbccy55si1l2zklz379afj88-emacs-evil-magit-0.4.2.drv'...
unpacking sources
unpacking source archive /nix/store/1hnbvjvq091zg2p62pgmb38mh60bfqn0-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
installing
Generating autoloads for evil-magit.el...
Generating autoloads for evil-magit.el...done
Wrote /nix/store/wbv4kqryz6lv0qddbnfdkwjp1fh5v4ly-emacs-evil-magit-0.4.2/share/emacs/site-lisp/elpa/evil-magit-0.4.2/evil-magit-autoloads.el
Wrote /nix/store/wbv4kqryz6lv0qddbnfdkwjp1fh5v4ly-emacs-evil-magit-0.4.2/share/emacs/site-lisp/elpa/evil-magit-0.4.2/evil-magit-autoloads.el
Checking /nix/store/wbv4kqryz6lv0qddbnfdkwjp1fh5v4ly-emacs-evil-magit-0.4.2/share/emacs/site-lisp/elpa/evil-magit-0.4.2...
Compiling /nix/store/wbv4kqryz6lv0qddbnfdkwjp1fh5v4ly-emacs-evil-magit-0.4.2/share/emacs/site-lisp/elpa/evil-magit-0.4.2/evil-magit-autoloads.el...
Compiling /nix/store/wbv4kqryz6lv0qddbnfdkwjp1fh5v4ly-emacs-evil-magit-0.4.2/share/emacs/site-lisp/elpa/evil-magit-0.4.2/evil-magit-pkg.el...
Compiling /nix/store/wbv4kqryz6lv0qddbnfdkwjp1fh5v4ly-emacs-evil-magit-0.4.2/share/emacs/site-lisp/elpa/evil-magit-0.4.2/evil-magit.el...
Done (Total of 1 file compiled, 2 skipped)
Searching for program: No such file or directory, git
builder for '/nix/store/isxb3zy7cbccy55si1l2zklz379afj88-emacs-evil-magit-0.4.2.drv' failed with exit code 255
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.62, NixOS, 18.09pre148985.4af9ee49f1e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(philipp): `"nixpkgs-18.09pre146471.d7d31fea7e7"`
 - channels(root): `"nixos-18.09pre148985.4af9ee49f1e"`
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44971
