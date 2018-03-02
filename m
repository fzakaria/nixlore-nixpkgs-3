From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git credential-osxkeychain does not appear to work [ darwin ]
Date: Fri, 02 Mar 2018 15:37:29 +0000
Message-ID: <36223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36223
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I installed `git` via `nix-env -iA latest.gitAndTools.gitFull`.
Everything installed fine, but my SSH credentials are not being cached correctly.
This appears to be a problem with `git credential-osxkeychain`.
Running `git credential-osxkeychain erase` hangs indefinitely. Any of the `git credential-osxkeychain` commands seem to hang too.
Using Apple's version of git available by `xcode-select --install` works as expected:
```
 git --version                 
git version 2.14.3 (Apple Git-98)
```


### Steps to reproduce

1. nix-env -iA latest.gitAndTools.gitFull
2. clone a private repo that requires your SSH key
3. enter the passphrase
4. clone another private repo and notice you still need to enter they passphrase

## Technical details
Note that `latest` is a channel I added with `nix-channel --add https://github.com/NixOS/nixpkgs/archive/master.tar.gz latest`
```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.03pre129212.098c7f3d945"`
 - channels(efx): `"nixpkgs-latest, latest"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36223
