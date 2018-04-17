From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-manpages fails to build on master
Date: Tue, 17 Apr 2018 22:17:09 +0000
Message-ID: <39090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39090
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixos-manpages fails to build on master 8d1089611138384f2af9bbcf9a1c8941287c87f6 , keeping nixos-unstable channels from advancing. Issue occurs on [hydra](https://hydra.nixos.org/build/72921369) and can be reproduced locally.

`git bisect` says 1a1f26ab3febb2fcd0586588bf9e10a4724604bc is the first bad commit, but that doesn't contain anything manual-related...

This may be related to https://github.com/NixOS/nixpkgs/issues/37903#issuecomment-376618117

Error message:

```
building '/nix/store/fd9qqwqvg9h2dbvg0814mkm9g92wd6p7-nixos-manpages.drv'...
runtime error: file /nix/store/dkb1sq02x4qd6azs5k4q9l2689p4fmnh-docbook-xsl-ns-1.79.1/xml/xsl/docbook/lib/lib.xsl line 60 element choose
xsltApplySequenceConstructor: A potential infinite template recursion was detected.
You can adjust xsltMaxDepth (--maxdepth) in order to raise the maximum number of nested template calls and variables/params (currently set to 3000).
Templates:
#0 name string.subst
#1 name string.subst
#2 name string.subst
#3 name string.subst
#4 name string.subst
#5 name string.subst
#6 name string.subst
#7 name string.subst
#8 name string.subst
#9 name string.subst
#10 name string.subst
#11 name string.subst
#12 name string.subst
#13 name string.subst
#14 name string.subst
Variables:
#0
replacement
target
string
#1
target
string
#2
string
#3
replacement
target
string
#4
target
string
#5
string
#6
replacement
target
string
#7
target
string
#8
string
#9
replacement
target
string
#10
target
string
#11
string
#12
replacement
target
string
#13
target
string
#14
string
no result for /nix/store/nyi1zyk5jgzzdj1716lmsx8wmiabmmms-nixos-manual-combined/man-pages-combined.xml
builder for '/nix/store/fd9qqwqvg9h2dbvg0814mkm9g92wd6p7-nixos-manpages.drv' failed with exit code 10
error: build of '/nix/store/fd9qqwqvg9h2dbvg0814mkm9g92wd6p7-nixos-manpages.drv' failed
```


### Steps to reproduce

nix-build nixos/release.nix -A manpages.x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39090
