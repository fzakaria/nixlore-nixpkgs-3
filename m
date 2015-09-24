From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Thu, 24 Sep 2015 18:40:03 +0000
Message-ID: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
# Main package
- elpy: init at 1.9.0 
# Dependencies
- find-file-in-project: init at 3.5
- highlight-indentation: init at 0.7.0
- pyvenv: init at 1.7
- yasnippet: init at 0.8.1
# Builds ok:

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:init-elpy+deps o [14:08:14]
$ nix-build -A emacs24PackagesNg.yasnippet -A emacs24PackagesNg.highlight-indentation -A emacs24PackagesNg.company -A emacs24PackagesNg.find-file-in-project -A emacs24PackagesNg.pyvenv -A emacs24PackagesNg.elpy
/nix/store/ngvlx7ki3x70pjfphr6x7i4p5zpgw275-emacs-yasnippet-0.8.1
/nix/store/s9gp9232r18cqr1q5ypry1i3yx9w92ia-emacs-highlight-indentation-0.7.0
/nix/store/2bki2d0102v2g4cdrf4d6ydp3x7yxv58-emacs-company-0.8.12
/nix/store/rdhq26ma66pgx07raxmpmmxl0lykwl33-emacs-find-file-in-project-3.5
/nix/store/y87rsa72km7mf1yi5xmigph8xj6l45c4-emacs-pyvenv-1.7
/nix/store/fpy7x6kmif5fypf2jcaaks83qxg7jw4r-emacs-elpy-1.9.0

# tony at corellia in ~/repo/perso/nixpkgs on git:init-elpy+deps o [14:29:54]
$ tree result*
result
├── nix-support
│   └── setup-hook
└── share
└── emacs
└── site-lisp
└── elpa
└── yasnippet-0.8.1
├── yasnippet-autoloads.el
├── yasnippet-autoloads.el~
├── yasnippet-debug.el
├── yasnippet-debug.elc
├── yasnippet.el
├── yasnippet.elc
├── yasnippet-pkg.el
├── yasnippet-tests.el
└── yasnippet-tests.elc

result-2
├── nix-support
│   └── setup-hook
└── share
└── emacs
└── site-lisp
└── elpa
└── highlight-indentation-0.7.0
├── highlight-indentation-autoloads.el
├── highlight-indentation-autoloads.el~
├── highlight-indentation.el
├── highlight-indentation.elc
├── highlight-indentation-pkg.el
└── highlight-indentation-pkg.elc

result-3... company is not needed for check as this already exists

result-4
├── nix-support
│   └── setup-hook
└── share
└── emacs
└── site-lisp
└── elpa
└── find-file-in-project-3.5
├── find-file-in-project-autoloads.el
├── find-file-in-project-autoloads.el~
├── find-file-in-project.el
├── find-file-in-project.elc
├── find-file-in-project-pkg.el
└── find-file-in-project-pkg.elc

result-5
├── nix-support
│   └── setup-hook
└── share
└── emacs
└── site-lisp
└── elpa
└── pyvenv-1.7
├── pyvenv-autoloads.el
├── pyvenv-autoloads.el~
├── pyvenv.el
├── pyvenv.elc
├── pyvenv-pkg.el
└── pyvenv-pkg.elc

result-6
├── nix-support
│   ├── propagated-native-build-inputs
│   ├── propagated-user-env-packages
│   └── setup-hook
└── share
└── emacs
└── site-lisp
└── elpa
└── elpy-1.9.0
├── elpy-autoloads.el
├── elpy-autoloads.el~
├── elpy.el
├── elpy.elc
├── elpy-pkg.el
├── elpy-refactor.el
└── elpy-refactor.elc

36 directories, 97 files
```

Once installed, the package is found in the user's store:

``` sh
# tony at corellia in ~ [14:31:37]
$ f ~/.nix-profile/ elpy | grep emacs
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/elpy-1.9.0

# tony at corellia in ~ [14:31:50]
$ f ~/.nix-profile/ elpy | grep emacs
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/elpy-1.9.0

# tony at corellia in ~ [14:31:53]
$ f ~/.nix-profile/ yasnippet | grep emacs
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/yasnippet-0.8.1

# tony at corellia in ~ [14:32:01]
$ f ~/.nix-profile/ find-file-in-project | grep emacs
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/find-file-in-project-3.5

# tony at corellia in ~ [14:32:08]
$ f ~/.nix-profile/ pyvenv | grep emacs
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/pyvenv-1.7

# tony at corellia in ~ [14:32:19]
$ f ~/.nix-profile/ highlight-indentation | grep emacs
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/highlight-indentation-0.7.0
```

Once emacs's started, the package is detected as installed by emacs' M-x package-list-packages.
Also, `M-x elpy-config` triggers itself.

So everything is ok.

Thanks @oxij for the troubleshoot help.

Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10043
base-commit: 6070cd09fc8382528788e86d44537a7d9ccdd9f1
