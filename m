From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom editor's Git integration not working
Date: Mon, 21 Aug 2017 10:14:43 +0000
Message-ID: <28436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28436
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Atom editor ships with Git and GitHub integration bundled since version 1.18.0 (https://github.com/atom/github). On NixOS it does not work.

The errors in the developer's console:

```
Error spawning: git rev-parse --resolve-git-dir /home/tadeusz/Projects/graphql-playground/.git in /home/tadeusz/Projects/graphql-playground
Error: spawn /nix/store/a5hs8xijhzd03pgcdrgxra4ha7b3wrmr-atom-1.19.0/share/atom/resources/app/node_modules/dugite/git/bin/git ENOENT
/nix/store/a5hs8xijhzd03pgcdrgxra4ha7b3wrmr-atom-1.19.0/share/atom/resources/app/node_modules/dugite/build/lib/git-process.js:82 Uncaught (in promise) Error: Git could not be found at the expected path: '/nix/store/a5hs8xijhzd03pgcdrgxra4ha7b3wrmr-atom-1.19.0/share/atom/resources/app/node_modules/dugite/git/bin/git'. This might be a problem with how the application is packaged, so confirm this folder hasn't been removed when packaging.
```

Seems like GitHub integration package is shipped with it's own `git` binary and indeed trying to execute it from a shell results in `no such file or directory` error:

```
$ ls -oh /nix/store/a5hs8xijhzd03pgcdrgxra4ha7b3wrmr-atom-1.19.0/share/atom/resources/app/node_modules/dugite/git/bin/git
-r-xr-xr-x 1 root 2.0M Jan  1  1970 /nix/store/a5hs8xijhzd03pgcdrgxra4ha7b3wrmr-atom-1.19.0/share/atom/resources/app/node_modules/dugite/git/bin/git
$ /nix/store/a5hs8xijhzd03pgcdrgxra4ha7b3wrmr-atom-1.19.0/share/atom/resources/app/node_modules/dugite/git/bin/git
zsh: no such file or directory: /nix/store/a5hs8xijhzd03pgcdrgxra4ha7b3wrmr-atom-1.19.0/share/atom/resources/app/node_modules/dugite/git/bin/git
```
 
I suppose the `git` binary needs to be patched with `patchelf` and I would love to contribute a PR, but frankly I'm a JavaScript monkey 🐒 and can't figure out where to start, so I'll do the next best thing and file an issue.

### Steps to reproduce

1.  Install atom editor:

    ```
    nix-shell --packages atom git
    ```

1.  Initialize a Git repository:

    ```
    mkdir test-atom-git-integration
    cd test-atom-git-integration
    git init
    ```

1.  Make some changes and start Atom editor

    ```
    echo "Why U no work? 🙈 🙉 🙊 " >  README.md
    atom .
    ```

1.  If it's not already opened, open Git panel with `ctrl-9`

1.  Note that tree view shows changes correctly (green README.md file), but the Git panel is empty

1.  Open Dev Tools and see red error messages.


## Technical details

* System: 17.09pre113107.a0306821fd (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09pre113107.a0306821fd
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28436
