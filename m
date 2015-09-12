From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs24PackagesNg.org2jekyll: init at 0.1.8
Date: Sat, 12 Sep 2015 16:34:00 +0000
Message-ID: <9829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9829
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

My tests, build, install + runtime:

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:init-org2jekyll o [18:25:47]
$ nix-build -A emacs24PackagesNg.org2jekyll
/nix/store/scangc9afbjq89h873wp6i6ranj4w7dw-emacs-org2jekyll-0.1.8

# tony at corellia in ~/repo/perso/nixpkgs on git:init-org2jekyll o [18:25:53]
$ tree result
result
├── nix-support
│   ├── propagated-native-build-inputs
│   ├── propagated-user-env-packages
│   └── setup-hook
└── share
└── emacs
└── site-lisp
└── elpa
└── org2jekyll-0.1.8
├── org2jekyll-autoloads.el
├── org2jekyll-autoloads.el~
├── org2jekyll.el
├── org2jekyll.elc
├── org2jekyll-pkg.el
└── org2jekyll-pkg.elc

6 directories, 9 files

# tony at corellia in ~/repo/perso/nixpkgs on git:init-org2jekyll o [18:28:33]
$ nix-env -f . -iA emacs24PackagesNg.org2jekyll
installing ‘emacs-org2jekyll-0.1.8’
building path (s) ‘/nix/store/y3h0wpx9z30cp13qg8f7anpysm5lbygh-user-environment’
created 365 symlinks in user environment

# tony at corellia in ~/repo/perso/nixpkgs on git:init-org2jekyll o [18:29:00]
$ tree $ (f ~/.nix-profile/ org2jekyll)
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/org2jekyll-0.1.8
├── org2jekyll-autoloads.el
├── org2jekyll-autoloads.el~
├── org2jekyll.el
├── org2jekyll.elc
├── org2jekyll-pkg.el
└── org2jekyll-pkg.elc

0 directories, 6 files
```

(EDIT) - in emacs,  `M-x org2jekyll-TAB` returns the org2jekyll possibilities

Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9829
base-commit: 55415f2cf2c6ee0732aaee72a906171d37eedc9d
