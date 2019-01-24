From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git drops nix store paths into git hook shebangs, breaking them on GC
Date: Thu, 24 Jan 2019 19:48:43 +0000
Message-ID: <54550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54550
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Today I got:

```
$ git commit
fatal: cannot run .git/hooks/pre-commit: No such file or directory
```

But the file `.git/hooks/pre-commit` exists.

The issue is that it has a nix path in the generated shebang:

```
$ head -n1 .git/hooks/pre-commit
#!/nix/store/010yd8jls8w4vcnql4zhjbnyp2yay5pl-bash-4.4-p5/bin/bash
```

This path doesn't exist, because it was garbage collected.

### Steps to reproduce

* Install some `git` + `bash` versions via nix
* `git clone` any repo with it
* GC the `bash` version away that was generated into the hook

### Solution

These shebangs should not have the full git path hardcoded.

Probably one of nixpkgs shebang-replacer scripts replaces it in the hook templates installed from the source code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54550
