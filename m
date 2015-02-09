From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] add package.el-based emacs package builder
Date: Mon, 09 Feb 2015 00:40:04 +0000
Message-ID: <6250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6250
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this to manage my emacs packages for a few months now and it works very nicely for me. I use melpa's `package-build.el` to assemble the packages, and then the standard `package-install` to install them.

To install emacs packages you can run
```
nix-env -iA emacsMelpa.<package>
```
or, like I do, use a `buildEnv` to organize them. Packages reference their dependencies, so you only have to install the top-level packages you actually care about.

Then, in my `.emacs` I just initialize `package.el. with
```
(require 'package)
(setq package-archives nil
      package-user-dir "~/.nix-profile/share/emacs/site-lisp/elpa")
(package-initialize)
```
and proceed as usual.

At the moment, the set of packages is pretty small and ad-hoc, basically just the ones I personally use. I'm open to a more automated method of generating/updating the package list.

/cc @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6250
base-commit: c08716029b1be561967338cb9adce338a67d5d05
