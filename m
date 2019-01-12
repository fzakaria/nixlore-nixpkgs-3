From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages: forge package missing dependencies?
Date: Sat, 12 Jan 2019 19:19:03 +0000
Message-ID: <53853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53853
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Forge not working as expected.

Running `Mx - forge` gives error: `No EmacSQL SQLite binary available, aborting`

I think perhaps the `emacsql` dependency requires some additional build-steps.

cc @adisbladis 

### Steps to reproduce

`nix-shell -p emacsPackagesNg.melpaPackages.magit emacsPackagesNg.melpaPackages.forge`
`emacs -Q`

`M-x package-initialize`

`M-x magit-status` on any git repository
`M-x forge-pull`

Error message:

```
Compiling EmacSQL SQLite binary ...
emacsql-sqlite-ensure-binary: No EmacSQL SQLite binary available, aborting
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.1, NixOS, 19.03.git.46717df (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/home/jethro/nix-config/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53853
