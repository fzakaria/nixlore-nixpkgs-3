From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs24PackagesNg.markdown-toc: init at 0.0.8
Date: Sat, 12 Sep 2015 16:48:26 +0000
Message-ID: <9831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9831
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

My tests:

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:init-markdown-toc x [18:40:33]
$ nix-build -A emacs24PackagesNg.markdown-toc 
/nix/store/skpycxhhinyw1fvz2xfmdfajsjwcwr9r-emacs-markdown-toc-0.0.8

# tony at corellia in ~/repo/perso/nixpkgs on git:init-markdown-toc x [18:40:44]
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
└── markdown-toc-0.0.8
├── markdown-toc-autoloads.el
├── markdown-toc-autoloads.el~
├── markdown-toc.el
├── markdown-toc.elc
├── markdown-toc-pkg.el
└── markdown-toc-pkg.elc

6 directories, 9 files


# tony at corellia in ~/repo/perso/nixpkgs on git:init-markdown-toc x [18:43:07]
$ f ~/.nix-profile/ "markdown-toc"
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/markdown-toc-0.0.8

# tony at corellia in ~/repo/perso/nixpkgs on git:init-markdown-toc x [18:43:10]
$ tree $ (f ~/.nix-profile/ "markdown-toc")
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/markdown-toc-0.0.8
├── markdown-toc-autoloads.el
├── markdown-toc-autoloads.el~
├── markdown-toc.el
├── markdown-toc.elc
├── markdown-toc-pkg.el
└── markdown-toc-pkg.elc

0 directories, 6 files
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9831
base-commit: 5a3a42d1f75bbaa9579b6e7b6e4bbfdb4a1015ca
