From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-new: build of trivial packageset fails
Date: Tue, 08 Mar 2016 15:54:08 +0000
Message-ID: <13764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13764
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-build -E 'with import <nixpkgs> {}; with texlive; combine {} '
these derivations will be built:
  /nix/store/si8lxq99l9kmrd631fmi4ldjw91l62ld-hyphens.sed.drv
  /nix/store/0syl7by3hxvrk3n04hxdd27ypija251j-texlive-combined-2015.drv
building path(s) ‘/nix/store/bymh855b6bz3ab79di4dxlk5n7kaf7gb-hyphens.sed’
building path(s) ‘/nix/store/rmsz6f1kvai0iwda6hfl55w97148xs4l-texlive-combined-2015’
created 1 symlinks in user environment
/nix/store/xqlf0dmmzi79mhn7b51shmfqw6lq59y3-stdenv/setup: line 849: cd: ./share/texmf/web2c/: No such file or directory
builder for ‘/nix/store/0syl7by3hxvrk3n04hxdd27ypija251j-texlive-combined-2015.drv’ failed with exit code 1
error: build of ‘/nix/store/0syl7by3hxvrk3n04hxdd27ypija251j-texlive-combined-2015.drv’ failed
```
(it also fails with a package in the `combine` attrset)

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13764
