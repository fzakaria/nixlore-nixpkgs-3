From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: error when local url is a string
Date: Mon, 15 Aug 2016 08:57:57 +0000
Message-ID: <17747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17747
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
pkgs.fetchgit { 
    url = /some/git/repo;
    ...
};
```

works whereas

```
pkgs.fetchgit { 
    url = "/some/git/repo";
    ...
};
```

doesn't. The error doesn't happen with remote urls.

```
$ nix-build -A texlive.empaposter
these derivations will be built:
  /nix/store/bcx1gz7w1pf7dka7f6cg41m63shisgza-empaposter-e4c2bc5.drv
building path(s) ‘/nix/store/1qr05gf42z277n06n3w69nrckshfag28-empaposter-e4c2bc5’
exporting /home/freddy/Code/configuration/empaposter (rev e4c2bc5981b1cb8bd289fab435305e9d1a40c7b1) into /nix/store/1qr05gf42z277n06n3w69nrckshfag28-empaposter-e4c2bc5
Initialized empty Git repository in /nix/store/1qr05gf42z277n06n3w69nrckshfag28-empaposter-e4c2bc5/.git/
fatal: '/home/freddy/Code/configuration/empaposter' does not appear to be a git repository
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
fatal: '/home/freddy/Code/configuration/empaposter' does not appear to be a git repository
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
Unable to checkout e4c2bc5981b1cb8bd289fab435305e9d1a40c7b1 from /home/freddy/Code/configuration/empaposter.
builder for ‘/nix/store/bcx1gz7w1pf7dka7f6cg41m63shisgza-empaposter-e4c2bc5.drv’ failed with exit code 1
error: build of ‘/nix/store/bcx1gz7w1pf7dka7f6cg41m63shisgza-empaposter-e4c2bc5.drv’ failed
```
## Technical details

`16.09.git.43da8b1 (Flounder)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17747
