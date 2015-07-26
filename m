From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git tags for NixOS releases
Date: Sun, 26 Jul 2015 21:31:17 +0000
Message-ID: <9009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9009
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose that when NixOS releases are made, an _annotated git tag_ is made. Simply `git tag -a -m "Release X.Y" vX.Y [commit]`. Of course, if you want to make it also _signed_, be my guest :-)

Git tags should solve this (IMHO) unfortunate situation:

```
$ cd nixpkgs
$ git describe 
fatal: No annotated tags can describe '1bb59f2c571fa5ab9c1718162ea958ab30a959c5'.
However, there were unannotated tags: try --tags.
$ git describe --tags
last-glibc-2.13-41859-g1bb59f2
```

For the last couple of releases, @edolstra has implemented logic on the release branches to embed the "number of commits since release" into the NixOS version number (`nixos-version`, `/etc/os-release`). With a git tag, `git describe` in a nixpkgs git tree would also give this info "for free".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9009
