From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [emacs-package] org-trello: 0.6.9.3 -> 0.7.5, dash-functional: init at 2.11.0 (dep)
Date: Tue, 08 Sep 2015 15:24:59 +0000
Message-ID: <9724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9724
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Summary
- dash-functional: init at 2.11.0 (org-trello dependency)
- org-trello: 0.6.9.3 -> 0.7.5
# Test

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:update-org-trello o [17:04:08]
$ nix-build -A emacs24PackagesNg.org-trello -A emacs24PackagesNg.dash-functional
/nix/store/1a3qnhrq2qcmg4m1vvjzq04wqymk0gh2-emacs-org-trello-0.7.5
/nix/store/y4mw6yldmzdpc2n2qrkrgisifca90aql-emacs-dash-functional-2.11.0

# tony at corellia in ~/repo/perso/nixpkgs on git:update-org-trello o [17:04:10]
$ tree result result-2
result
├── nix-support
│   ├── propagated-native-build-inputs
│   ├── propagated-user-env-packages
│   └── setup-hook
└── share
    └── emacs
        └── site-lisp
            └── elpa
                └── org-trello-0.7.5
                    ├── org-trello-action.el
                    ├── org-trello-action.elc
                    ├── org-trello-api.el
                    ├── org-trello-api.elc
                    ├── org-trello-autoloads.el
                    ├── org-trello-autoloads.el~
                    ├── org-trello-backend.el
                    ├── org-trello-backend.elc
                    ├── org-trello-buffer.el
                    ├── org-trello-buffer.elc
                    ├── org-trello-cbx.el
                    ├── org-trello-cbx.elc
                    ├── org-trello-controller.el
                    ├── org-trello-controller.elc
                    ├── org-trello-data.el
                    ├── org-trello-data.elc
                    ├── org-trello-date.el
                    ├── org-trello-date.elc
                    ├── org-trello-deferred.el
                    ├── org-trello-deferred.elc
                    ├── org-trello-entity.el
                    ├── org-trello-entity.elc
                    ├── org-trello-hash.el
                    ├── org-trello-hash.elc
                    ├── org-trello-input.el
                    ├── org-trello-input.elc
                    ├── org-trello-log.el
                    ├── org-trello-log.elc
                    ├── org-trello-pkg.el
                    ├── org-trello-proxy.el
                    ├── org-trello-proxy.elc
                    ├── org-trello-query.el
                    ├── org-trello-query.elc
                    ├── org-trello-setup.el
                    ├── org-trello-setup.elc
                    ├── org-trello-tools.el
                    ├── org-trello-tools-test.el
                    ├── org-trello-utils.el
                    └── org-trello-utils.elc
result-2
├── nix-support
│   ├── propagated-native-build-inputs
│   ├── propagated-user-env-packages
│   └── setup-hook
└── share
    └── emacs
        └── site-lisp
            └── elpa
                └── dash-functional-2.11.0
                    ├── dash-functional-autoloads.el
                    ├── dash-functional-autoloads.el~
                    ├── dash-functional.el
                    ├── dash-functional.elc
                    ├── dash-functional-pkg.el
                    └── dash-functional-pkg.elc

12 directories, 51 files
```

Once installed (`nix-env -f . -A ...`) :

``` sh
# tony at corellia in ~ [17:12:22]
$ f ~/.nix-profile/share/emacs/ org-trello
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/org-trello-0.6.9.3
/home/tony/.nix-profile/share/emacs/site-lisp/elpa/org-trello-0.7.5
```

Note:
- f is an alias on find
- 0.6.9.3 is the current installed version from my `emacs-env`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9724
base-commit: 57c33c1c54dba43c52b0e2d488dd4a77b3a896e2
