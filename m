From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It's not possible to build go1.6 because the go1.5 package is not laid out correctly
Date: Tue, 01 Mar 2016 21:27:50 +0000
Message-ID: <13606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13606
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go1.6 needs a GOROOT_BOOTSTRAP to utilize in order to build.

In NixOS, I did the following:

```
$ ls -al `which go`

$ ls /nix/store/jvlfyk5r4hrxxpzffxcp3jhi7fxf052v-go-1.5.3/share/go
api  bin  doc  lib  misc  pkg  src  test  AUTHORS  CONTRIBUTING.md  CONTRIBUTORS  favicon.ico  LICENSE  PATENTS  README.md  robots.txt  VERSION
```

which looks good... but the problem is:

```
$ cd ~/code/golang/go/src

$ git checkout go1.6

$ export GOROOT_BOOTSTRAP=/nix/store/jvlfyk5r4hrxxpzffxcp3jhi7fxf052v-go-1.5.3/share/go

$ ./make.all
ERROR: Cannot find /nix/store/jvlfyk5r4hrxxpzffxcp3jhi7fxf052v-go-1.5.3/share/go/bin/go.

$ ls $GOROOT_BOOTSTRAP/bin/

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13606
