From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent changes in gettext break git (at least git-rebase)
Date: Sat, 20 Feb 2016 12:20:49 +0000
Message-ID: <13150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13150
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of buggy output:

```
/nix/store/0mj281929f2zxm8jcl2143vhbrywjj1n-git-2.7.0/libexec/git-core/git-rebase: line 62:  gettext: command not found
```

Temporary workaround -- put `pkgs.gettext` to systemEnvironment

/cc @vcunat bug possible come with 74bda15a94490feef13dd7313f64255acc3d6af3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13150
