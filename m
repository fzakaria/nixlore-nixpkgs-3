From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-node-package.nix takes excessive amount of time
Date: Mon, 29 Aug 2016 18:00:11 +0000
Message-ID: <18090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18090
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A profile of `NIX_COUNT_CALLS=1 nix-env -qa --drv-path` on Nixpkgs master shows that `build-node-package.nix` is the most dominant function during evaluation:

```
calls to 9295 functions:
    210846 anonymous function at /home/eelco/Dev/nixpkgs-stable/pkgs/development/web/nodejs/build-node-package.nix:314:33
    201017 anonymous function at /home/eelco/Dev/nixpkgs-stable/pkgs/tools/typesetting/tex/texlive-new/combine.nix:31:36
    201017 anonymous function at /home/eelco/Dev/nixpkgs-stable/pkgs/tools/typesetting/tex/texlive-new/combine.nix:31:39
     93926 ‘optional’ at /home/eelco/Dev/nixpkgs-stable/lib/lists.nix:175:14
     93926 ‘optional’ at /home/eelco/Dev/nixpkgs-stable/lib/lists.nix:175:20
...
```

In fact about 23% of Nixpkgs evaluation time is spent in nodejs stuff.

This is strange because hardly any nodejs packages are included in the output:

```
$ nix-env -f ~/Dev/nixpkgs -qa --drv-path | grep nodejs | wc -l
14
```

So it looks like there is some opportunity for optimisation here...
### Steps to reproduce
## Technical details
- System: 16.03.git.7a41a40M
- Nix version: 1.11.2
- Nixpkgs version: 8a84fc0217344990b646cbfbf01037b935407a40

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18090
