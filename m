From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerEnv can't download gems from SSH
Date: Thu, 29 Oct 2015 14:55:50 +0000
Message-ID: <10694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10694
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using bundlerEnv it fails to download gems over SSH because git can't find the ssh executable.

```
building path(s) ‘/nix/store/z6amrblfgz6bkqrnbva77gjmky15ny9g-api.kevincox.ca-b55a4ec’
exporting git@bitbucket.org:kevincox/api.kevincox.ca.git (rev b55a4ec0d6bcb312ee002d5d508d96c140feebe8) into /nix/store/z6amrblfgz6bkqrnbva77gjmky15ny9g-api.kevincox.ca-b55a4ec
Initialized empty Git repository in /nix/store/z6amrblfgz6bkqrnbva77gjmky15ny9g-api.kevincox.ca-b55a4ec/.git/
error: cannot run ssh: No such file or directory
fatal: unable to fork
error: cannot run ssh: No such file or directory
fatal: unable to fork
Unable to checkout b55a4ec0d6bcb312ee002d5d508d96c140feebe8 from git@bitbucket.org:kevincox/api.kevincox.ca.git.
builder for ‘/nix/store/d4cjdkflr3cqgh03ws59hb793zzhlar7-api.kevincox.ca-b55a4ec.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/jfr9xdw81jpa761vibfvzdsylrqyq8pp-gemset.rb.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kfr1kw1z3d79kb5fy81iwap9ljdr91zj-sources.rb.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/x5cylaanbn1llp09mg6spl1yzhlj9rps-api.kevincox.ca.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dkzvvxmwg91hr7k7nan1h6z5ma2n3sxc-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ll03y11i6pyz575xycjyzfjnkx9gsv5c-nixos-system-9.s.kevincox.ca-16.03pre70441.9d106f7.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5ki576r2pwhfrracwzsmgaqq24fdimam-nixops-machines.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/5ki576r2pwhfrracwzsmgaqq24fdimam-nixops-machines.drv’ failed
error: unable to build all machine configurations
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10694
