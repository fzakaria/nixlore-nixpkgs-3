From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Preview: Emacs enhancements
Date: Fri, 17 Apr 2015 17:38:59 +0000
Message-ID: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a preview for the community of some changes to Emacs packaging I have been preparing. I have been using this for some time already and I hope there is still enough time to get it into NixOS 15.05. There are two large changes:
1. Packages are generated automatically by downloading metadata from ELPA, Marmalade, MELPA, and org-mode ELPA.
2. A wrapper is provided so that the expression `emacsWithPackages [ pkgA pkgB ... ]` provides an Emacs which knows about the specified packages.

I look forward to your feedback!
## Package Generation

**TL;DR**: Automatically-updated expressions for 1822 Emacs packages.

The package metadata can be downloaded from any `package.el`-compatible server. An unholy mixture of Elisp and Haskell converts the S-expression downloaded from the server to JSON; along the way, all the packages are downloaded and hashed. This JSON is loaded into a Nix expression using `builtins.fromJSON` and a set of packages is born! Two package sets are provided, `emacs-packages` includes packages from ELPA, Marmalade, and stable MELPA, while `emacs-packages-unstable` adds packages from unstable MELPA and org-mode ELPA.

Features:
- The package updater is _fast_. Downloading and hashing all the sources listed above, 1822 packages total, takes <10 minutes on my 7-year-old laptop over Wi-Fi. (The updater is a separate package and will be available shortly.)
- Package metadata is updated incrementally, i.e. only new packages are downloaded and hashed. Incremental updates take 30-50 seconds.
- The package expressions are built by the lovely `melpaBuild`.
## Emacs Wrapper

The Emacs wrapper defines environments for Emacs without having packages installed in the user or system profiles. File collisions between packages and Emacs is a major cause of breakage. (I'm looking at you, org-mode!) Now, I just have this in my `environment.systemPackages`:
```
    (emacsWithPackages (with emacs-packages-unstable; [
      auctex company company-ghc diminish
      evil evil-leader flycheck git-auto-commit-mode
      git-timemachine haskell-mode helm magit
      markdown-mode monokai-theme
      org-plus-contrib rainbow-delimiters
      undo-tree use-package
    ]))
```
and everything Just Works!

The wrapper works by creating a custom `site-start.el` file which adds the packages to `load-path` and wrapping Emacs so the custom start-up file is found first. Adding packages to the load path this way comes at the price of start-up time: my load times increased about 5% (0.15 seconds) due to this change. Of course, all my packages actually _work_ now, so that's a big bonus. Of course, it is still possible to use an un-wrapped Emacs, which will read packages from the user and system profiles as before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7431
base-commit: 3e49fdd0fac89a868d6ed19524563c0be37742f2
